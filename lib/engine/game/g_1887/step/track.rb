# frozen_string_literal: true

require_relative '../../g_1822/step/track'

module Engine
  module Game
    module G1887
      module Step
        class Track < G1822::Step::Track
          def setup
            super
            @extra_track_companies = []
          end

          def required_upgrades(entity)
            return [] unless @game.industry?(entity)

            colors = @game.industry_upgrades(entity)
            cost = colors.sum { |c| Game::INDUSTRY_UPGRADES.fetch(c).first }
            entity.cash >= cost ? colors : []
          end

          def actions(entity)
            if entity == current_entity && !@extra_track_companies.empty?
              return @extra_track_companies.any? { |c| c.all_abilities.any? } ? ['choose'] : []
            end

            return ['choose'] if entity == current_entity && !required_upgrades(entity).empty?

            super
          end

          def choice_name
            return 'Additional tile lay' unless @extra_track_companies.empty?

            'Upgrade the industry home tile'
          end

          def choices
            return { 'finish_track' => 'Finish track without an extra tile' } unless @extra_track_companies.empty?

            colors = required_upgrades(current_entity)
            cost = colors.sum { |c| Game::INDUSTRY_UPGRADES.fetch(c).first }
            { 'upgrade' => "Upgrade #{current_entity.coordinates} to #{colors.last} for #{@game.format_currency(cost)}" }
          end

          def process_choose(action)
            unless @extra_track_companies.empty?
              raise GameError, 'Invalid track choice' unless action.choice == 'finish_track'

              pass!
              return
            end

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
            return unless passed?

            companies = action.entity.companies.select { |c| %w[P11 P14].include?(c.id) && c.all_abilities.any? }
            return if companies.empty? || !@game.offer_extra_track_after?(action)

            special = @round.steps.find { |step| step.is_a?(SpecialTrack) }
            connected = @game.graph_for_entity(action.entity).connected_hexes(action.entity)
            @extra_track_companies = companies.select do |company|
              connected.any? { |hex, _| hex && !special.potential_tiles(company, hex).empty? }
            end
            unpass! unless @extra_track_companies.empty?
          end
        end
      end
    end
  end
end
