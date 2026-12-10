# frozen_string_literal: true

require_relative '../../g_1822/step/track'

module Engine
  module Game
    module G1887
      module Step
        class Track < G1822::Step::Track
          def required_upgrades(entity)
            return [] unless @game.industry?(entity)

            colors = @game.industry_upgrades(entity)
            cost = colors.sum { |c| Game::INDUSTRY_UPGRADES.fetch(c).first }
            entity.cash >= cost ? colors : []
          end

          def actions(entity)
            return ['choose'] if entity == current_entity && !required_upgrades(entity).empty?

            super
          end

          def choice_name
            'Upgrade the industry home tile'
          end

          def choices
            colors = required_upgrades(current_entity)
            cost = colors.sum { |c| Game::INDUSTRY_UPGRADES.fetch(c).first }
            { 'upgrade' => "Upgrade #{current_entity.coordinates} to #{colors.last} for #{@game.format_currency(cost)}" }
          end

          def process_choose(action)
            colors = required_upgrades(action.entity)
            raise GameError, 'No mandatory industry upgrade' if colors.empty? || action.choice != 'upgrade'

            @game.upgrade_industry!(action.entity, colors)
            @round.laid_hexes << @game.hex_by_id(action.entity.coordinates)
            pass!
          end

          def can_lay_tile?(entity)
            return !get_tile_lay(entity).nil? if @game.industry?(entity)

            super
          end

          def available_hex(entity, hex)
            return if hex == @round.twin_cities_hex
            return if %w[A L].include?(hex.tile.label.to_s) && hex.tile.towns.any?

            super
          end

          def process_lay_tile(action)
            raise GameError, 'P14 already built here this turn' if action.hex == @round.twin_cities_hex

            if %w[A L].include?(action.hex.tile.label.to_s) && action.hex.tile.towns.any?
              raise GameError, 'Only the owning industry can upgrade its home'
            end

            super
            @game.pay_lumber_bonus(action.entity) if action.tile.color == :yellow
          end
        end
      end
    end
  end
end
