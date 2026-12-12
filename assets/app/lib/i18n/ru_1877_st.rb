# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1877ST = RuGameText.new(
      cards: {
      },
      labels: {
        'Par Corporation' => 'Назначить номинал компании',
        'Buy Additional Shares' => 'Купить дополнительные акции',
        'Buy Additional Shares for Half Price' => 'Купить дополнительные акции за половину цены',
        'Acquire Corporation' => 'Поглотить компанию',
        'Done (Buy Shares for Half Price)' => 'Завершить покупку акций за половину цены',
        'Run Route' => 'Провести маршрут',
        'SL Trigger' => 'Образование SL и конец партии',
        'SL will form at end of OR, game ends at end of following OR set' => 'SL образуется в конце этого операционного раунда. Партия завершится в конце следующей серии операционных раундов.',
      },
    )
  end
end
