# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1812 = RuGameText.new(
      cards: {
        'P1' => 'Особых свойств нет.',
        'P6' => 'Обменяйте приватку на скидку £40 при покупке нового поезда из депо.',
        'P2' => 'Компания получает £10 за каждый рейс в Leeds (C14).',
        'P3' => 'Компания получает £10 за каждый рейс поезда G в Newcastle Port (F3).',
        'P4' => 'Компания получает £10 за каждый рейс в Sheffield (C18).',
        'P5' => 'Компания получает £10 за каждый рейс в York (E14). Кроме того, компания может дополнительно уложить по жёлтому тайлу в D15, E17.',
        'P7' => 'Компания получает £10 за каждый рейс в Middlesbrough (E8). Кроме того, компания может дополнительно уложить по жёлтому тайлу в C8, D9, E8.',
        'P8' => 'Компания получает £10 за каждый рейс поезда G в Newcastle Port (F3). Кроме того, компания может дополнительно уложить по жёлтому тайлу в C6, D7.',
        'P9' => 'Компания получает £10 за каждый рейс поезда G в Whitby Port (H9). Кроме того, компания может дополнительно уложить по жёлтому тайлу в F13, G12, G10.',
        'P10' => 'Компания получает £20 за каждый рейс в Carlisle (A8). Кроме того, компания может дополнительно уложить по жёлтому тайлу в B3, C4, D3.',
        'P11' => 'Компания получает £20 за каждый рейс в Hull (G16).',
        'P12' => 'Компания получает £20 за каждый рейс поезда G в Hartlepool Port (G6). Кроме того, компания может дополнительно уложить по жёлтому тайлу в F7.',
      },
      labels: {
        'Train Export to CN' => 'Экспорт поездов в CN',
        'At the end of each OR the next available train will be exported
                            (given to the CN, triggering phase change as if purchased)' => 'В конце каждого операционного раунда следующий доступный поезд переходит CN. Фаза меняется так же, как при покупке.',
        'Green Minors become available' => 'Открываются зелёные минорки.',
        'Majors can be started' => 'Можно открывать крупные компании.',
        'Minors cannot start' => 'Открывать минорки больше нельзя.',
        'Minors are nationalized' => 'Минорки национализируются.',
        'Nationalize Private Companies' => 'Национализация приваток',
        'Private companies close, paying their owner their value' => 'Приватки закрываются, их владельцы получают номинал.',
        'Train trade in allowed' => 'Обмен поездов',
        'Trains can be traded in for 50% towards Phase 8 trains' => 'При покупке поезда фазы 8 можно сдать старый поезд и зачесть 50% его стоимости.',
        'Trainless Nationalization' => 'Национализация компаний без поездов',
        'Operating Trainless Minors are nationalized, Operating Trainless Majors may nationalize' => 'Действующие минорки без поездов национализируются обязательно. Действующие крупные компании без поездов могут согласиться на национализацию.',
        'Unsold 3/2G will convert to 3+1/2G+1' => 'Непроданные 3/2G станут 3+1/2G+1',
        'At the end of the OR set when the first 3/2G train is purchased, all remaining trains of that rank are converted to 3+1/2G+1 trains' => 'В конце серии операционных раундов, в которой куплен первый 3/2G, все оставшиеся поезда этого типа превращаются в 3+1/2G+1.',
        'Remove some minors' => 'Убрать часть минорок',
        '2-3 players: randomly choose 2n+2 minors (where n is the number of players) and remove the rest from the game.' => 'При двух или трёх игроках случайно выберите 2n+2 минорок, где n — число игроков. Остальные уберите.',
      },
    )
  end
end
