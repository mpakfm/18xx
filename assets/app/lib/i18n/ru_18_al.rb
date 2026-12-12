# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru18AL = RuGameText.new(
      cards: {
        'TR' => 'Особых свойств нет.',
        'SNAR' => 'Компания может поставить жетон Warrior Coal Field в город со значком шахты — Gadsden, Anniston, Oxmoor, Birmingham или Tuscaloosa. Город должен быть в пределах досягаемости одного из её поездов. Каждый её поезд, маршрут которого проходит через этот город, приносит дополнительно 10. Установка не закрывает приватку. В начале фазы 6 жетон убирают.',
        'BLC' => 'На шаге строительства компания может бесплатно уложить тайл Lumber Terminal №445 на пустом болотном гексе, даже без соединения со своими станциями. Тайл укладывается дополнительно к обычной укладке, остаётся навсегда и не улучшается. Приватка остаётся открытой.',
        'M&C' => 'Компания получает жетоны Robert E. Lee (+20 к маршруту через Atlanta и Birmingham) и Pan American (+40 через Nashville и Mobile). В каждом операционном раунде каждый жетон можно назначить одному поезду, в том числе оба одному. Жетоны убирают при смене президента компании.',
        'NDY' => 'Компания может купить один новый поезд у банка с 50% скидкой. Приватка закрывается.',
      },
      labels: {
        'Remove Tokens' => 'Снятие жетона',
        'Warrior Coal Field token removed' => 'Уберите жетон Warrior Coal Field.',
        'Interplayer Company Buy' => 'Сделки между игроками',
        'Companies can be bought between players' => 'Игроки могут покупать приватки друг у друга.',
        'Limited Train Buy' => 'Ограничение на покупку поездов',
        'Corporations can only buy one train from the bank per OR' => 'За операционный раунд компания может купить у банка только один поезд.',
        'Extra yellow' => 'Дополнительный жёлтый тайл',
        'Allow corporation to lay 2 yellows its first OR' => 'В первый операционный ход компания может уложить два жёлтых тайла.',
        'Move L&N home' => 'Другая домашняя станция L&N',
        'Move L&N home city to Decatur - Nashville becomes off board hex' => 'Домашняя станция L&N переносится в Decatur. Nashville становится внешним направлением.',
        'Unlimited 4D' => 'Неограниченные 4D',
        'Unlimited number of 4D' => 'Количество поездов 4D не ограничено.',
        'Hard rust' => 'Списание четвёрок',
        '4 trains rust when 7 train is bought' => 'При покупке поезда 7 поезда 4 списываются.',
      },
    )
  end
end
