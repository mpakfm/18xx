# frozen_string_literal: true

require_relative '../../g_1822/step/special_track'

module Engine
  module Game
    module G1887
      module Step
        class SpecialTrack < G1822::Step::SpecialTrack
          def actions(entity)
            return super unless entity&.company? && entity.id == 'P12'
            return [] unless entity.owner == @round.current_operator && abilities(entity)
            return ACTIONS if @company == entity

            step = @round.active_step
            return [] unless step.is_a?(Track) || step.is_a?(G1822::Step::Token) || step.is_a?(G1822::Step::Route)

            ACTIONS
          end

          def available_hex(entity, hex)
            entity = Array(entity).first
            return super unless entity.id == 'P12'
            return unless buildable?(hex)
            return if candidate_edges(hex).empty?

            hex_neighbors(entity.owner, hex)
          end

          def legal_tile_rotation?(entity, hex, tile)
            company = Array(entity).first
            return super unless company.id == 'P12'

            super && !(tile.exits & candidate_edges(hex)).empty?
          end

          def process_lay_tile(action)
            company = action.entity
            return super unless company.id == 'P12'

            hex = action.hex
            tile = action.tile
            ability = abilities(company)
            raise GameError, 'P12 requires a connected water crossing' unless available_hex(company, hex)
            unless potential_tiles(company, hex).any? { |t| t.name == tile.name }
              raise GameError, 'P12 requires a legal tile for the current phase'
            end

            tile.rotate!(action.rotation)
            edges = candidate_edges(hex) & tile.exits
            raise GameError, 'Point the track across the water border' if edges.empty?

            old = hex.tile
            lay_tile(action, spender: company.owner)
            connected = @game.graph_for_entity(company.owner).connected_paths(company.owner)
            edges.select! { |edge| tile.paths.any? { |p| p.exits.include?(edge) && connected[p] } }
            raise GameError, 'The track across the water must connect to the owning company' if edges.empty?

            @round.laid_hexes << hex
            @game.after_lay_tile(hex, old, tile)
            @game.pay_lumber_bonus(company.owner) if tile.color == :yellow
            ability.use!
            if @company
              @company = @second_edges = nil
              @log << "#{company.owner.id} completes the P12 water crossing"
            else
              @second_edges = edges.to_h { |edge| [hex.neighbors[edge], hex.invert(edge)] }
              unless @second_edges.keys.any? { |other| can_finish_crossing?(company, other) }
                raise GameError, 'No legal second tile can complete this water crossing'
              end

              @company = company
            end
          end

          def help
            return super unless @company

            'Lay the second P12 tile on the other side of the water border. Its track must meet the first tile.'
          end

          private

          def can_finish_crossing?(company, hex)
            potential_tiles(company, hex).any? do |tile|
              rotation = tile.rotation
              begin
                legal_tile_rotations(company, hex, tile).any?
              ensure
                tile.rotate!(rotation)
              end
            end
          end

          def buildable?(hex)
            !%i[blue gray red].include?(hex.tile.color) &&
              !(hex.tile.towns.any? && %w[A L].include?(hex.tile.label.to_s))
          end

          def candidate_edges(hex)
            return @second_edges.key?(hex) ? [@second_edges[hex]] : [] if @second_edges

            @game.water_edges[hex].select do |edge|
              other = hex.neighbors[edge]
              buildable?(other) && !(hex.targeting?(other) && other.targeting?(hex))
            end
          end
        end
      end
    end
  end
end
