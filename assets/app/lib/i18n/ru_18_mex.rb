# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru18MEX = RuGameText.new(
      cards: {
        'MCAR' => 'Особых свойств нет.',
        'CdB' => 'Компания может бесплатно поставить станцию в Santa Rosalia дополнительно к обычной установке. С фазы 2 железнодорожная компания может купить приватку за $15–30.',
        'KCMO' => 'На пустой F5 компания может дополнительно уложить неулучшаемый тайл Copper Canyon за $60 вместо $120. Соединение со станцией не требуется. Укладку выполняют на обычном шаге строительства. После неё приватка закрывается.',
        'A' => 'Владелец управляет миноркой A с домашней станцией в Tampico (M12). Продать приватку нельзя. В начале фазы 3½ минорка закрывается, а её владелец получает 5% NdM.',
        'B' => 'Владелец управляет миноркой B с домашней станцией в Mazatlán (K6). Продать приватку нельзя. В начале фазы 3½ минорка закрывается, а её владелец получает 5% NdM.',
        'C' => 'Владелец управляет миноркой C с домашней станцией в Oaxaca (S12). Продать приватку нельзя. В начале фазы 3½ минорка закрывается, а её владелец получает 10% UdY.',
        'MIR' => 'Покупатель получает 10% Chihuahua Pacific Railway (CHI).',
        'MNR' => 'Покупатель получает президентский сертификат NdM и сразу назначает номинал. Приватка закрывается, когда NdM покупает поезд. Железнодорожные компании не могут купить приватку.',
      },
      labels: {
        'Companies become buyable' => 'Разрешена покупка приваток',
        'All companies may now be bought in by corporation' => 'Железнодорожные компании могут покупать доступные приватки.',
        'Minors closed' => 'Закрытие минорок',
        'Minors closed, NdM becomes available for buy & sell during stock round' => 'Минорки закрываются. В фондовом раунде теперь можно покупать и продавать акции NdM.',
        'NdM merger' => 'Слияние с NdM',
        'Potential NdM merger if NdM has floated' => 'Если NdM начала работу, возможно слияние.',
        'Interplayer Company Buy' => 'Сделки между игроками',
        'Companies can be bought between players' => 'Игроки могут покупать приватки друг у друга.',
        'Limited Train Buy' => 'Ограничение на покупку поездов',
        'Corporations can only buy one train from the bank per OR' => 'За операционный раунд компания может купить у банка только один поезд.',
        'NdM unavailable' => 'Акции NdM недоступны',
        'NdM shares unavailable during stock round' => 'В фондовом раунде нельзя торговать акциями NdM.',
        'Extra yellow' => 'Дополнительные жёлтые тайлы',
        'Allow corporations to lay 3 yellow tiles their first OR' => 'В первый операционный ход компания может уложить три жёлтых тайла.',
        'Early buy of KCM&O private' => 'Ранняя покупка KCM&O',
        'KCM&O private may be bought in for up to face value' => 'Компании могут раньше купить KCM&O по цене не выше номинала.',
        'Delay minor close' => 'Отложить закрытие минорок',
        'Minor closes at the start of the SR following buy of first 3\'' => 'Минорки закрываются в начале фондового раунда после покупки первого поезда 3′.',
        'Hard rust' => 'Списание четвёрок',
        '4 trains rust when 6\' train is bought' => 'При покупке поезда 6′ поезда 4 списываются.',
        'Baja Variant' => 'Вариант Baja',
        'adds a private company which provides a teleport token to a new map hex.' => 'Добавляет приватку, дающую право поставить станцию без соединения с сетью в новом гексе карты.',
      },
    )
  end
end
