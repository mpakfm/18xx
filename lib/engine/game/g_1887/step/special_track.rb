# frozen_string_literal: true

require_relative '../../g_1822/step/special_track'

module Engine
  module Game
    module G1887
      module Step
        class SpecialTrack < G1822::Step::SpecialTrack
          def round_state
            super.merge(twin_cities_hex: nil)
          end

          def setup
            super
            @round.twin_cities_hex = nil
          end

          def actions(entity)
            return super unless entity&.company? && %w[P11 P12 P14].include?(entity.id)
            return [] unless entity.owner == @round.current_operator && abilities(entity)
            return @company == entity ? ACTIONS : [] if @company

            step = @round.active_step
            return [] unless step.is_a?(Track) || step.is_a?(G1822::Step::Token) || step.is_a?(G1822::Step::Route)

            ACTIONS
          end

          def available_hex(entity, hex)
            entity = Array(entity).first
            case entity.id
            when 'P11'
              return unless abilities(entity) && plain_track?(hex.tile)
            when 'P14'
              return unless abilities(entity) && hex.tile.label.to_s == 'OO' && !@round.laid_hexes.include?(hex)
            when 'P12'
              return unless buildable?(hex) && !candidate_edges(hex).empty?
            else
              return super
            end

            hex_neighbors(entity.owner, hex)
          end

          def potential_tiles(entity, hex)
            company = Array(entity).first
            return super unless %w[P11 P14].include?(company.id)
            return [] unless available_hex(company, hex)

            @game.tiles.uniq(&:name).select do |tile|
              next false if company.id == 'P11' && !plain_track?(tile)

              !tile.blocks_lay && @game.upgrades_to?(hex.tile, tile)
            end
          end

          def legal_tile_rotation?(entity, hex, tile)
            company = Array(entity).first
            return super unless company.id == 'P12'

            super && !(tile.exits & candidate_edges(hex)).empty?
          end

          def process_lay_tile(action)
            company = action.entity
            return lay_advanced_track(action) if %w[P11 P14].include?(company.id)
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

          def plain_track?(tile)
            %i[yellow green brown gray].include?(tile.color) && tile.paths.any? &&
              tile.city_towns.empty? && tile.offboards.empty? && tile.labels.empty?
          end

          def lay_advanced_track(action)
            company = action.entity
            hex = action.hex
            tile = action.tile
            unless @game.tiles.include?(tile) && potential_tiles(company, hex).any? { |candidate| candidate.name == tile.name }
              raise GameError, 'P14 needs a connected OO hex untouched this turn' if company.id == 'P14'

              raise GameError, 'P11 must upgrade connected plain track to its next color'
            end

            ability = abilities(company)
            old_tile = hex.tile
            lay_tile(action, spender: company.owner)
            @round.laid_hexes << hex
            @game.after_lay_tile(hex, old_tile, tile)
            @round.twin_cities_hex = hex if company.id == 'P14'
            @game.pay_lumber_bonus(company.owner) if tile.color == :yellow
            ability.use!(upgrade: old_tile.color != :white)
          end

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
            hex != @round.twin_cities_hex && !%i[blue gray red].include?(hex.tile.color) &&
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
