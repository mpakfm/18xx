# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1867 = RuGameText.new(
      cards: {
        '3' => 'Служебная компания.',
        'C&SL' => 'Особых свойств нет.',
        'NFB' => 'Каждый маршрут компании-владельца, проходящий через Buffalo, приносит ей дополнительно $10.',
        'MB' => 'Каждый маршрут компании-владельца, проходящий через Montreal, приносит ей дополнительно $10.',
        'QB' => 'Каждый маршрут компании-владельца, проходящий через Quebec, приносит ей дополнительно $10.',
        'SCT' => 'Каждый маршрут компании-владельца, проходящий через Detroit, приносит ей дополнительно $10.',
      },
      labels: {
        'Choose if Major is nationalized' => 'Решите, согласна ли крупная компания на национализацию',
        'Done Adding Corporations' => 'Завершить выбор компаний',
        'Choose Major Corporation' => 'Выберите крупную компанию',
        'Merge Minor Corporations' => 'Объединить минорки',
        'Failed merge, please undo' => 'Слияние не состоялось. Отмените действие.',
        'Bid on Companies' => 'Сделать ставку за компанию',
        'Choose tokens to remove' => 'Выберите станции для удаления',
        'Redeem Shares' => 'Выкупить акции',
        'Skip (Redeem)' => 'Пропустить выкуп',
        'Green Minors become available' => 'Открываются зелёные минорки.',
        'Majors can be started' => 'Можно открывать крупные компании.',
        'Minors cannot start' => 'Открывать минорки больше нельзя.',
        'Minors are nationalized' => 'Минорки национализируются.',
        'Nationalize Private Companies' => 'Национализация приваток',
        'Private companies close, paying their owner their value' => 'Приватки закрываются, их владельцы получают номинал.',
        'Train trade in allowed' => 'Сдача старых поездов',
        'Trains can be traded in for 50% towards Phase 8 trains' => 'При покупке поезда фазы 8 можно сдать старый поезд и зачесть 50% его стоимости.',
        'Trainless Nationalization' => 'Национализация компаний без поездов',
        'Operating Trainless Minors are nationalized, Operating Trainless Majors may nationalize' => 'Действующие минорки без поездов национализируются обязательно. Действующие крупные компании без поездов могут согласиться на национализацию.',
        'Train Export to CN' => 'Экспорт поездов в CN',
        'At the end of each OR the next available train will be exported
                            (given to the CN, triggering phase change as if purchased)' => 'В конце каждого операционного раунда следующий доступный поезд переходит CN. Фаза меняется так же, как при покупке.',
        'Grid Stock Market' => 'Двумерная биржа',
        'Play with the Grid (2D) Stock Market from 1861 rather than the default Column (1D) Stock Market' => 'Использовать биржевую таблицу из 1861 вместо одной колонки.',
      },
    )
  end
end
