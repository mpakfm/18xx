# frozen_string_literal: true

require 'net/http'

class Api
  hash_routes :api do |hr|
    # '/api/user[/*]'
    hr.on 'user' do |r|
      # POST '/api/user[/*]'
      r.post do
        # POST '/api/user/login'
        r.is 'login' do
          halt(403, 'Access denied') if Ban.banned_ip?(request.ip)
          halt(400, 'Could not find user') unless (user = User.by_email(r.params['email']))
          halt(401, 'Incorrect password') unless Auth.password_match?(user.password, r.params['password'])
          halt(403, 'This account has been banned') if Ban.banned_account?(user.id)
          unless user.verified?
            halt(401, 'Please verify your email before logging in. Check your spam folder and add ' \
                      'no-reply@18xx.games to your allowlist, or use "Resend verification email" below.')
          end

          login_user(user)
        end

        # POST '/api/user/'
        r.is do
          halt(403, 'Access denied') if Ban.banned_ip?(request.ip)
          name = r.params['name'].to_s.strip
          halt(400, 'Enter a player name.') if name.empty?
          password = r.params['password'].to_s
          halt(400, 'Enter a password of at least 8 characters.') if password.size < 8
          user = User.new
          user.password = password
          user.update_settings('name' => name, 'email' => "#{SecureRandom.uuid}@players.invalid",
                               'notifications' => 'none')
          user.settings['verified'] = true
          user.save
          login_user(user)
        end

        r.on %w[forgot reset resend_verification] do
          halt(400, 'Contact the playtest host for account recovery.')
        end

        not_authorized! unless user

        r.is 'test_notification' do
          test_notification(r)
        end

        # POST '/api/user/edit'
        r.post 'edit' do
          not_authorized! unless user

          password_changed = r.params['new_password'] && !r.params['new_password'].strip.empty?

          if password_changed
            current_pw = r.params['current_password'].to_s
            new_pw     = r.params['new_password'].to_s
            confirm_pw = r.params['new_password_confirmation'].to_s

            halt(400, 'Current password is required') if current_pw.empty?
            halt(400, 'New password and confirmation do not match') if new_pw != confirm_pw

            halt(401, 'Current password is incorrect') unless Auth.password_match?(user.password, current_pw)

            user.password = new_pw
          end

          user.update_settings(r.params)
          user.save

          # Clear the flag once the account holds a real, distinct address (the
          # save above would have raised on a collision).
          if user.settings['email_conflict'] && !user.email.end_with?('@aliased.18xx.games')
            user.settings.delete('email_conflict')
            user.settings.delete('aliased_email')
            user.save
          end

          if password_changed
            Session.where(user_id: user.id).delete
            issue_session(user)
          end

          response = { user: user.to_h(for_user: true) }
          response[:flash_opts] = { message: 'Password successfully changed', color: 'lightgreen' } if password_changed

          response
        end

        # POST '/api/user/logout'
        r.post 'logout' do
          session.destroy
          clear_cookies!
          { games: Game.home_games(nil, **r.params) }
        end

        # POST '/api/user/delete'
        r.is 'delete' do
          # A consented account must supply its password to delete (defense-in-depth
          # for an irreversible action). An un-consented account is still at the
          # consent gate, where deletion is the decline/escape hatch, so no password
          # is required there.
          if user.settings['consent'] && !Auth.password_match?(user.password, r.params['password'])
            halt(401, 'Incorrect password')
          end

          MessageBus.publish('/delete_user', user.id)
          clear_cookies!
          {}
        end
      end
    end
  end

  def test_notification(r)
    user_id = r.params['webhook_user_id']
    unless user_id.is_a?(String) && /\A[^\s<>]+\z/.match?(user_id)
      r.halt(400, webhook_error: 'Enter a webhook user ID without spaces.')
    end

    url = case r.params['webhook']
          when 'custom' then r.params['webhook_url']
          when 'slack' then ENV['SLACK_WEBHOOK_URL']
          else r.halt(400, webhook_error: 'Select a webhook.')
          end
    r.halt(400, webhook_error: 'Webhook URL is missing.') unless url.is_a?(String) && !url.strip.empty?

    # Match the game notification format accepted by both Telegram relay versions.
    message = %(Test notification in 18xx "Webhook test" (Test 1)\n#{r.base_url}/)
    code = Timeout.timeout(8) { Hooks.deliver(url.strip, user_id, message) }
    r.halt(422, webhook_error: 'A public HTTPS webhook is required and must be reachable.') unless code

    { webhook_status: code }
  rescue Timeout::Error, SocketError, IOError, SystemCallError, OpenSSL::SSL::SSLError, Net::HTTPBadResponse
    r.halt(502, webhook_error: 'Could not reach the webhook service.')
  end

  # Cloudflare Turnstile check for the unauthenticated auth endpoints, to stop
  # scripted signup/login abuse. Skipped in the test env; if the verify request
  # itself errors it fails closed in production, open elsewhere.
  def clear_cookies!
    request.response.set_cookie(
      'auth_token',
      value: nil,
      expires: Date.today - 1000,
      domain: nil,
      path: '/',
    )
  end

  def send_verification_email(user, base_url)
    user.settings['last_verification_sent'] = Time.now.to_i
    user.save

    link = "#{base_url}/verify?email=#{Rack::Utils.escape(user.email)}&hash=#{user.verification_hashes[1]}"
    html = ASSETS.html('assets/app/mail/verify.rb', user: user.to_h, link: link)
    Mail.send(user, '18xx.games Verify Your Email', html)
  rescue StandardError => e
    API_LOGGER.error("Failed to send verification email to #{user&.email}: #{e}")
  end

  def issue_session(user)
    token = Session.create(token: SecureRandom.hex, user: user, ip: request.ip).token

    request.response.set_cookie(
      'auth_token',
      value: token,
      expires: Date.today + Session::EXPIRE_TIME,
      domain: nil,
      httponly: true,
      secure: PRODUCTION,
      same_site: :lax,
      path: '/',
    )
  end

  def login_user(user)
    issue_session(user)

    {
      user: user.to_h(for_user: true),
      games: Game.home_games(user, **request.params),
    }
  end
end
