# frozen_string_literal: true

require 'set'

module ClubPresence
  ONLINE = 'club:presence:online'
  PLAYING = 'club:presence:playing'
  TIMEOUT = 75

  def self.touch(session_id, tab_id, playing)
    tab = "#{session_id}:#{tab_id}"
    now = Time.now.to_i
    Bus.redis.multi do |redis|
      redis.zadd(ONLINE, now, tab)
      playing ? redis.zadd(PLAYING, now, tab) : redis.zrem(PLAYING, tab)
      [ONLINE, PLAYING].each do |key|
        redis.zremrangebyscore(key, '-inf', now - TIMEOUT)
        redis.expire(key, TIMEOUT)
      end
    end
  end

  def self.players
    since = "(#{Time.now.to_i - TIMEOUT}"
    online, playing = Bus.redis.multi do |redis|
      redis.zrangebyscore(ONLINE, since, '+inf')
      redis.zrangebyscore(PLAYING, since, '+inf')
    end
    return [] if online.empty?

    sessions = online.map { |tab| tab.to_i }.uniq
    live_sessions = playing.map { |tab| tab.to_i }.to_set
    rows = Session.join(:users, id: :user_id).where(Sequel[:sessions][:id] => sessions)
                  .select_map([Sequel[:sessions][:id], Sequel[:users][:id], Sequel[:users][:name]])

    rows.group_by { |_, user_id, _| user_id }.map do |_user_id, records|
      { name: records.first.last, playing: records.any? { |session_id, _, _| live_sessions.include?(session_id) } }
    end.sort_by { |player| player[:name].downcase }
  end

  def self.playing?(user_id, game_id)
    return false unless game_id

    game = Game.where(id: game_id, status: 'active').first
    game && game.settings['is_async'] == false && GameUser.where(game_id: game_id, user_id: user_id).any?
  end
end
