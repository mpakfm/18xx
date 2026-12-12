# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    RuRollingStock = RuGameText.new(
      cards: {
      },
      labels: {
        'Company' => 'Компания',
        'Value' => 'Стоимость',
        'Range' => 'Диапазон цен',
        'Income' => 'Доход',
        'Price' => 'Цена',
        'Owner' => 'Владелец',
        'Cash' => 'Касса',
        'Book' => 'Балансовая стоимость',
        'Available to Form' => 'Можно учредить',
        'Company Revenue:' => 'Доход компаний',
        'Synergies:' => 'Доход от сочетаний компаний',
        'Cost of Ownership:' => 'Расходы на содержание',
        'Ability Income:' => 'Доход от особых свойств',
        'Select Dividends' => 'Назначить дивиденды',
        'Choose a Corporation to IPO' => 'Выберите корпорацию для выхода на биржу',
        'Propose, accept or reject acquisition offers' => 'Предложить, принять или отклонить сделку по приобретению',
        'Close Companies' => 'Закрыть компании',
        'Issue Share' => 'Выпустить акцию',
        'Skip (Issue)' => 'Пропустить выпуск',
        'Pass (Bid)' => 'Пас на торгах',
        'Corporation hit max stock value' => 'Цена акций корпорации достигла максимума.',
        'End card flipped' => 'Открыта карта конца партии.',
        'End card flipped : Game Ends on next phase 7' => 'Открыта карта конца партии. Игра завершится в следующей фазе 7.',
        'Target Book Value by Share Price' => 'Целевая балансовая стоимость при текущей цене акции',
        'Short Game' => 'Короткая партия',
        'Shorter game with reduced company deck' => 'Партия с уменьшенной колодой компаний.',
      },
    )
  end
end
