# frozen_string_literal: true

require 'lib/i18n'
require 'view/create_game'
require 'view/logo'

module View
  class Navigation < Snabberb::Component
    include Lib::I18n

    needs :app_route, default: nil, store: true
    needs :user, default: nil, store: true

    def render
      other_links = [language_button, item('Rules comparison', '/rules'), item('About', '/about')]

      if @user
        other_links << item('Admin', '/admin') if @user.dig('settings', 'admin')
        other_links << item(t('Profile (%{name})', name: @user['name']), "/profile/#{@user['id']}")
      else
        other_links << item('Signup', '/signup')
        other_links << item('Login', '/login')
      end

      props = {
        style: {
          display: 'flex',
          padding: '0.75vmin 0',
          boxShadow: '0 2px 0 0 gainsboro',
          justifyContent: 'space-between',
        },
      }

      h('div#header', props, [
        h(Logo),
        render_other_links(other_links),
      ])
    end

    def language_button
      language, label = russian? ? %w[en English] : %w[ru Русский]
      click = lambda do
        Lib::Storage[Lib::I18n.storage_key(@user)] = language
        update
      end
      h('button#ui_language', { attrs: { type: 'button', lang: language }, on: { click: click } }, label)
    end

    def item(name, href)
      props = {
        attrs: {
          href: href,
        },
        style: {
          margin: '0 0.5rem',
        },
      }
      h(:a, props, t(name))
    end

    def render_other_links(other_links)
      children = other_links.map do |link|
        link
      end

      nav_props = {
        style: {
          margin: 'auto 0',
        },
      }
      h('div#nav', nav_props, children)
    end
  end
end
