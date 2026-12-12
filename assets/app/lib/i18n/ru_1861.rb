# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1861 = RuGameText.new(
      cards: {
        '3' => 'Служебная компания.',
        'TSR' => 'Особых свойств нет.',
        'BSS' => 'Каждый маршрут компании-владельца, проходящий через Odessa, приносит ей дополнительно 10₽.',
        'MYR' => 'Каждый маршрут компании-владельца, проходящий через Moscow, приносит ей дополнительно 10₽.',
        'MRR' => 'Каждый маршрут компании-владельца, проходящий через Moscow, приносит ей дополнительно 10₽.',
        'WVR' => 'Каждый маршрут компании-владельца, проходящий через Poland, приносит ей дополнительно 10₽.',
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
        'National railway operates' => 'Государственная дорога работает',
        'After the minors and majors operates the national runs trains, withholds and buys as many trains as possible' => 'После минорок и крупных компаний государственная дорога проводит поезда, оставляет доход в кассе и покупает столько поездов, сколько может.',
        'Column Stock Market' => 'Одномерная биржа',
        'Play with the Column (1D) Stock Market from 1867 rather than the default Grid (2D) Stock Market' => 'Использовать биржу с одной колонкой из 1867.',
        'RSR Exports Trains' => 'RSR экспортирует поезда',
        'The RSR does not operate and has no treasury. Instead, the next available train is exported at the end of each OR set while the RSR would operate (phases 4-7)' => 'У RSR нет кассы и операционных ходов. В фазах 4–7 в конце каждой серии операционных раундов следующий доступный поезд уходит на экспорт.',
        'First 6-Train Ends Game' => 'Первый поезд 6 запускает финал',
        'The game end is triggered by the purchase of the first 6-train rather than the first 8-train. Finish the current OR, then play two more ORs with a stock round in the usual sequence' => 'Покупка первого поезда 6 запускает конец партии. Завершите текущий операционный раунд и сыграйте ещё два операционных раунда, проводя фондовый раунд в обычном порядке.',
        'Phase 8 Train Upgrades' => 'Обмен поездов в фазе 8',
        'In phase 8, a corporation may trade in a train towards the purchase of an 8, 2+2 or 5+5E train, as in 1867' => 'В фазе 8 можно сдать старый поезд в зачёт покупки поезда 8, 2+2 или 5+5E по правилам 1867.',
      },
    )
  end
end
