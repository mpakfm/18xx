# frozen_string_literal: true

require_relative '../../g_1822/step/dividend'

module Engine
  module Game
    module G1887
      module Step
        class Dividend < G1822::Step::Dividend
          def skip!
            entity = current_entity
            return super unless @game.industry?(entity)

            revenue = @game.industry_revenue(entity)
            half = revenue / 2
            kind = revenue.positive? ? 'half' : 'withhold'
            action = Engine::Action::Dividend.new(entity, kind: kind)
            action.id = @game.actions.last&.id
            entity.operating_history[[@game.turn, @round.round_num]] =
              Engine::OperatingInfo.new([], action, revenue, @round.laid_hexes)
            @log << "#{entity.id} earns #{@game.format_currency(revenue)} from its industry"
            payout_corporation(half, entity)
            payout_shares(entity, revenue - half) if revenue.positive?
            change_share_price(entity, share_price_change(entity, revenue))
            pass!
          end
        end
      end
    end
  end
end
