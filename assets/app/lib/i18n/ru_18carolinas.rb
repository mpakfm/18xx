# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru18Carolinas = RuGameText.new(
      cards: {
        'SCCRR' => 'Можно продать банку на $30 дешевле номинала.',
        'HWR' => 'Можно продать банку на $30 дешевле номинала.',
        'LCCR' => 'Можно продать банку на $30 дешевле номинала.',
        'WRR' => 'Можно продать банку на $30 дешевле номинала.',
      },
      labels: {
        'Track Conversion' => 'Переход на единую колею',
        'Track will be standardized to either Northern or Southern gauge' => 'Все пути будут приведены к северной или южной ширине колеи.',
      },
    )
  end
end
