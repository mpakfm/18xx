# frozen_string_literal: true

require 'lib/i18n/ru_1817'

module Lib
  module I18n
    module Ru1817NA
      def self.label(text)
        Ru1817.label(text)
      end

      def self.description(company)
        case company.id
        when 'DTC'
          'При строительстве можно уложить особый жёлтый тайл Denver (F14) без соединения с сетью. ' \
            'Если другая компания первой застроит этот гекс, право пропадёт.'
        when 'UBC'
          'Два жетона мостов с бонусом $10 за проезд. Можно ставить в Winnipeg или New Orleans без соединения ' \
            'с сетью, максимум один мост в городе. При укладке жёлтого тайла компания освобождается от платы $10 за реку.'
        when 'MINC', 'MAJC'
          "#{Ru1817::MINES.fetch(company.id)} При укладке жёлтого тайла в горах рядом с доходным пунктом можно поставить " \
            'шахту и сэкономить $15 за рельеф. Гекс шахты приносит $10 за проезд и не считается остановкой. ' \
            'Улучшать этот тайл, начинать или заканчивать на нём маршрут нельзя.'
        else
          Ru1817.description(company)
        end
      end
    end
  end
end
