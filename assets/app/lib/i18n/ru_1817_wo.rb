# frozen_string_literal: true

require 'lib/i18n/ru_1817'

module Lib
  module I18n
    module Ru1817WO
      def self.label(text)
        return 'В Nieuw Zeeland (L9) можно открывать компании.' if text == 'Nieuw Zealand opens for new IPOs'

        Ru1817.label(text)
      end

      def self.description(company)
        case company.id
        when 'PSM'
          'При строительстве можно уложить особый жёлтый тайл New Pittsburgh (I6) без соединения с сетью. ' \
            'Если другая компания первой застроит этот гекс, право пропадёт.'
        when 'ME'
          'При укладке жёлтого тайла в океанском гексе компания получает $20. Сначала оплатите укладку.'
        when 'OBC'
          'Один жетон моста с бонусом $10 за проезд. Можно поставить в Mare Nostrum или Dynasties без соединения ' \
            'с сетью, максимум один мост в городе. При укладке жёлтого тайла компания освобождается от платы $10 за реку.'
        when 'MINC', 'CM'
          "#{Ru1817::MINES.fetch(company.id)} При укладке жёлтого тайла в океанском гексе рядом с доходным пунктом " \
            'можно поставить шахту и сэкономить $15 за рельеф. В C8 ставить шахту нельзя. Гекс шахты приносит $10 ' \
            'за проезд и не считается остановкой. Улучшать этот тайл, начинать или заканчивать на нём маршрут нельзя.'
        else
          Ru1817.description(company)
        end
      end
    end
  end
end
