# frozen_string_literal: true

class Api
  hash_routes :api do |hr|
    hr.on 'presence' do |r|
      r.post do
        not_authorized! unless user

        tab = r.params['_client_id']
        halt(400, 'Invalid tab') unless tab.is_a?(String) && /\A[a-zA-Z0-9_-]{1,80}\z/.match?(tab)
        game_id = r.params['game_id']
        halt(400, 'Invalid game') unless game_id.nil? || (game_id.is_a?(Integer) && game_id.between?(1, 2_147_483_647))

        ClubPresence.touch(session.id, tab, ClubPresence.playing?(user.id, game_id))
        r.params['lobby'] == true ? { players: ClubPresence.players } : {}
      end
    end
  end
end
