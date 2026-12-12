# frozen_string_literal: true

require_relative '../../g_1822/step/buy_sell_par_shares'

module Engine
  module Game
    module G1887
      module Step
        class BuySellParShares < G1822::Step::BuySellParShares
          def min_bid(company)
            [super, company.min_price].max if company
          end
        end
      end
    end
  end
end
