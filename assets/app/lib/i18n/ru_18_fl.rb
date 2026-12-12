# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru18FL = RuGameText.new(
      cards: {
        'TR' => 'Победитель получает приоритет в первом фондовом раунде. Можно закрыть приватку, чтобы компания дополнительно уложила жёлтый тайл. Рельеф оплачивается как обычно.',
        'POSC' => 'Закройте приватку, чтобы действующая компания получила жетон порта и поставила его в портовом городе. Для этой компании доход города увеличится на $20.',
        'TC' => 'Компания может бесплатно поставить дополнительную станцию в город с жёлтым тайлом или выше без соединения с сетью. Жетон не занимает обычного станционного места.',
        'FECCTC' => 'В комплекте одна акция Florida East Coast Railway. Приватка закрывается при покупке первого поезда FECR.',
      },
      labels: {
        'Florida Keys Hurricane' => 'Ураган на Florida Keys',
        'Track and hotels in the Florida Keys (M24, M26) is removed' => 'Уберите путь и отели в Florida Keys (M24, M26).',
        'Port Token Removed' => 'Уберите жетон порта.',
        'Forced Conversions' => 'Обязательная конверсия',
        'All remaining 5 share corporations immediately convert to 10 share corporations' => 'Все оставшиеся компании из пяти акций немедленно становятся компаниями из десяти акций.',
        'Hotel Bonus Doubled' => 'Удвоение дохода отелей',
        'Hotel bonus increases from $10 to $20' => 'Бонус отеля увеличивается с $10 до $20.',
        'Corporations May Convert' => 'Добровольная конверсия',
        'At the start of a corporations Operating turn it
                           may choose to convert to a 10 share corporation' => 'В начале своего операционного хода компания может стать компанией из десяти акций.',
        '(2p only) 70% Corporation Holding Limit' => 'До 70% акций при игре вдвоём',
        'When enabled, in a 2p game a player can hold up to 70% of a corporation\'s shares' => 'При игре вдвоём игрок может владеть до 70% акций одной компании.',
      },
    )
  end
end
