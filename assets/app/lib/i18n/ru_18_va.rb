# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru18VA = RuGameText.new(
      cards: {
        'P1' => 'Закройте приватку, чтобы навсегда увеличить на $10 доход любого города на карте только для этой компании. Внешние направления выбирать нельзя.',
        'P2' => 'Закройте приватку, чтобы действующая компания получила скидку $200 на покупку поезда из депо.',
        'P3' => 'Закрыв приватку, компания навсегда повышает свой лимит поездов на один либо дополнительно ставит бесплатную неблокирующую станцию в гекс с городским местом. Свободное место и соединение с сетью не требуются.',
        'P4' => 'Это президентский сертификат Baltimore & Ohio.',
      },
      labels: {
        'Forced Conversions' => 'Обязательная конверсия',
        'All remaining 5 share corporations immediately convert to 10 share corporations' => 'Все оставшиеся компании из пяти акций немедленно становятся компаниями из десяти акций.',
        'CMD Bonus Income' => 'Бонус CMD',
        'nG trains running to CMD zones with a corporation\'s token get a $20 x n bonus to their treasury' => 'Поезд nG, посещающий зону CMD с жетоном своей компании, приносит в её кассу дополнительно $20 × n.',
        'Offboard Bonus' => 'Бонус внешнего направления',
        'n trains running to red offboards with a corporation\'s token in it double the value of the offboard' => 'Поезд n удваивает доход красного внешнего направления, если там стоит жетон своей компании.',
        'Corporations May Convert' => 'Добровольная конверсия',
        'At the start of a corporations Operating turn it
                           may choose to convert to a 10 share corporation' => 'В начале своего операционного хода компания может стать компанией из десяти акций.',
        'Limited Train Buy' => 'Ограничение на покупку поездов',
        'Corporations may only buy one train of each type from the bank per OR' => 'За операционный раунд компания может купить у банка только один поезд каждого типа.',
        '(2p only) 70% Corporation Holding Limit' => 'До 70% акций при игре вдвоём',
        'When enabled, in a 2p game a player can hold up to 70% of a corporation\'s shares' => 'При игре вдвоём игрок может владеть до 70% акций одной компании.',
      },
    )
  end
end
