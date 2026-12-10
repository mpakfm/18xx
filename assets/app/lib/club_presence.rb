# frozen_string_literal: true

# backtick_javascript: true

module Lib
  class ClubPresence
    def initialize(root, connection)
      @root = root
      @connection = connection
      `window.setInterval(function () { self.$refresh() }, 20000)`
      `document.addEventListener('visibilitychange', function () { self.$refresh() })`
      `window.addEventListener('online', function () { self.$refresh() })`
    end

    def visit(user_id, route)
      path = route.to_s.split(/[?#]/).first
      game_id = path&.match(%r{\A/game/(\d+)/?\z})&.[](1)&.to_i
      context = [user_id, game_id, path == '/']
      return if context == @context

      @root.store(:online_players, nil, skip: true) if @context&.first != user_id
      @context = context
      refresh
    end

    def refresh
      return if @sending || !@context&.first || `document.hidden`

      context = @context
      @sending = true
      @connection.post('/presence', { game_id: context[1], lobby: context[2] }) do |data|
        @sending = false
        if @context != context
          refresh
        elsif context[2]
          players = data['players'] || :unavailable
          @root.store(:online_players, players) unless @root.store[:online_players] == players
        end
      end
    end
  end
end
