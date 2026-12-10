# frozen_string_literal: true

require_relative '../../graph'

module Engine
  module Game
    module G1887
      class Graph < Engine::Graph
        def extra_root_hexes(entity)
          @game.industry?(entity) ? home_hexes(entity) : super
        end

        def extra_root_nodes(entity)
          @game.industry?(entity) ? home_hex_nodes(entity) : super
        end
      end
    end
  end
end
