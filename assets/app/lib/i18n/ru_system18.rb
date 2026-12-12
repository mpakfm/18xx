# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    RuSystem18 = RuGameText.new(
      cards: {
        'P1' => 'Победитель получает первое место в порядке хода.',
        'AF' => 'Дополнительный доход $20 за Aberdeen. Пока приваткой владеет игрок, она не закрывается.',
        'TS' => 'Особых свойств нет.',
        'LW' => 'Пока приваткой владеет игрок, она не закрывается. Если при покупке первого поезда 5 ею владеет игрок, доход увеличивается до 50 и продать приватку железнодорожной компании больше нельзя.',
        'DGN' => 'Даёт право открыть компанию DGN.',
        'GFN' => 'Даёт право открыть компанию GFN.',
        'PHX' => 'Даёт право открыть компанию PHX.',
        'KKN' => 'Даёт право открыть компанию KKN.',
        'SPX' => 'Даёт право открыть компанию SPX.',
        'PGS' => 'Даёт право открыть компанию PGS.',
        'MY' => 'Каждый маршрут компании-владельца через Moscow приносит ей дополнительно 10 ₽.',
        'MR' => 'Каждый маршрут компании-владельца через Moscow приносит ей дополнительно 10 ₽.',
      },
      labels: {
        'Map: Northeast US' => 'Карта «Northeast US»',
        'Map: France' => 'Карта «France»',
        'Map: Twisting Tracks' => 'Карта «Twisting Tracks»',
        'Map: UK Limited' => 'Карта «UK Limited»',
        'Map: China Rapid Development' => 'Карта «China Rapid Development»',
        'Map: Poland' => 'Карта «Poland»',
        'Map: Britain' => 'Карта «Britain»',
        'Map: Britain-North' => 'Карта «Britain-North»',
        'Map: Britain-South' => 'Карта «Britain-South»',
        'Map: Northern Italy' => 'Карта «Northern Italy»',
        'Map: Mississippi' => 'Карта «Mississippi»',
        'Map: Scotland' => 'Карта «Scotland»',
        'Map: Russia' => 'Карта «Russia»',
        'Map: Gotland' => 'Карта «Gotland»',
      },
    )
  end
end
