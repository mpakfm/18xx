# frozen_string_literal: true

require 'lib/i18n/ru_1849'

module Lib
  module I18n
    module Ru1849Boot
      def self.description(company)
        case company.id
        when 'SCE' then 'Пока приваткой владеет игрок, гекс Caserta (F8) заблокирован.'
        when 'SMS'
          "Вместо обычных шагов укладки пути и установки станции компания-владелец может закрыть приватку и выбрать прибрежный город. Подходит любой город, кроме Foggia, Campobasso, L’Aquila и Potenza. Там можно уложить или улучшить тайл, поставить станцию или сделать и то и другое. Соединение с сетью не требуется. Остальные правила укладки и установки станции действуют."
        else Ru1849.description(company)
        end
      end

      def self.label(text)
        case text
        when 'Avezzano Earthquake' then 'Землетрясение в Avezzano'
        when 'Avezzano (C7) loses connection to Rome, revenue reduced to 10.'
          'Avezzano (C7) теряет соединение с Roma. Доход снижается до 10.'
        else Ru1849.label(text)
        end
      end
    end
  end
end
