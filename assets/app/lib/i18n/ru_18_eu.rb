# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru18EU = RuGameText.new(
      cards: {
      },
      labels: {
        'Discard Pullman' => 'Сбросить вагон Pullman',
        'Minor Exchange' => 'Обмен минорок',
        'Conduct the Minor Company Final Exchange Round immediately prior to the next Stock Round.' => 'Непосредственно перед следующим фондовым раундом проведите заключительный раунд обмена минорок.',
        'Minor Train Limit: 2' => 'Лимит минорки — 2 поезда',
        'Minor companies are limited to owning 2 trains.' => 'Минорка может владеть максимум двумя поездами.',
        'Minor Train Limit: 1' => 'Лимит минорки — 1 поезд',
        'Minor companies are limited to owning 1 train.' => 'Минорка может владеть только одним поездом.',
        'Full Capitalization' => 'Полная капитализация',
        'Corporations may be formed without exchanging a minor, selecting any open city. The five remaining shares are placed in the bank pool, with the par price paid to the corporation.' => 'Можно открыть компанию без обмена минорки, выбрав любой свободный город. Оставшиеся пять акций поступают на рынок, а компания получает за них номинал.',
        'Extra 3 Train' => 'Дополнительный поезд 3',
        'Players wishing to try the optional trains might add a single 3 train in the four-player game, and either two 3 trains or a 3 train and the 4 train in the five or six-player game.' => 'При четырёх игроках можно добавить один поезд 3. При пяти или шести игроках можно добавить либо два поезда 3, либо по одному поезду 3 и 4.',
        'Another Extra 3 Train' => 'Ещё один поезд 3',
        'See Extra 3 Train' => 'Сочетается с опцией «Дополнительный поезд 3».',
        'Extra 4 Train' => 'Дополнительный поезд 4',
      },
    )
  end
end
