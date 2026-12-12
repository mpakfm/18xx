# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1870 = RuGameText.new(
      cards: {
        'GRSC' => 'Особых свойств нет.',
        'MRBC' => 'Пока приватку не закроют или не продадут железнодорожной компании, строить путь вдоль Mississippi River можно, а пересекать реку укладкой или улучшением нельзя. Компания-владелец получает скидку $40 на строительство в одном гексе реки. В первой фазе Missouri Pacific или St.Louis Southwestern может купить приватку за $20–40. При покупке в свой первый операционный раунд дорога может бесплатно уложить тайл домашнего города сверх обычных укладок. Улучшать этот тайл в том же раунде нельзя.',
        'SCC' => 'Компания-владелец может поставить жетон в город к западу от Mississippi River. Гексы, через которые проходит сама река, исключены. Жетон увеличивает доход города на $10 только для этой компании. Приватка остаётся открытой.',
        'GSC' => 'Владелец выбирает один жетон — открытого или закрытого порта — и ставит в Memphis (H17), Baton Rouge (M14), Mobile (M20), Galveston (N7) или New Orleans (N17). Оба жетона дают владельцу дополнительно $20 за этот город. Открытый порт также даёт другим компаниям $10. Установка закрытого порта закрывает приватку. Открытый порт можно заменить закрытым в одном из последующих операционных раундов.',
        'SLSF' => 'Покупатель получает президентский сертификат St.Louis-San Francisco Railway и назначает номинал. Эта дорога может начать работу уже при продаже 20%. Другие компании не могут купить приватку.',
        'MKT' => 'В комплекте 10% Missouri-Kansas-Texas Railroad.',
      },
      labels: {
        'Pay or withhold connection dividends' => 'Выплатить или удержать дивиденды за соединение',
        'Check for new connection runs' => 'Проверить рейсы до пунктов назначения',
        'Return Connection Token' => 'Вернуть жетон соединения',
        'Price protect shares' => 'Защитить курс акций',
        'Companies become buyable' => 'Разрешена покупка приваток',
        'All companies may now be bought in by corporation' => 'Железнодорожные компании могут покупать доступные приватки.',
        'Remove Tokens' => 'Снятие жетонов',
        'Remove private company tokens' => 'Уберите жетоны приваток.',
        'Interplayer Company Buy' => 'Сделки между игроками',
        'Companies can be bought between players' => 'Игроки могут покупать приватки друг у друга.',
        'Diesels variant (Alpha)' => 'Вариант с дизелями (альфа)',
        'Diesel trains replace 8, 10, and 12 trains. Uses all 1830 Diesel rules.' => 'Вместо поездов 8, 10 и 12 используются дизели по правилам 1830.',
        '$400 Finish' => 'Конец партии на $400',
        'Game ends as soon as a corporation hits 400 on the stock market. No further operations.' => 'Партия немедленно завершается, когда курс любой компании достигает $400.',
        'Bill Dixon\'s original rules' => 'Первоначальные правила Bill Dixon',
        'Selecting this option will enable all of the options below, to play by Dixon\'s original rules for the game.' => 'Включает все перечисленные ниже опции первоначальной редакции.',
        'Station Marker Wars' => 'Конкуренция за станционные места',
        'Destination tokens on non-offboard hexes now use up a token space. A new space is created if no space is available, but if the tile is later upgraded and a new token space would be opened, the destination token will fill that space.' => 'Внутри карты жетон назначения занимает станционное место. Если свободных мест нет, добавьте его. Если улучшение позже откроет дополнительное обычное место, жетон назначения займёт его.',
        'Original, more restrictive tile set' => 'Первоначальный набор тайлов',
        'This is the tile set included in Bill Dixon\'s original rules for the game.' => 'Используется более ограниченный набор тайлов первой редакции Bill Dixon.',
        'Maximum reissue $200' => 'Повторный выпуск до $200',
        'Limits the maximum price that a corporation can reissue shares at to $200.' => 'При повторном выпуске акций цена ограничена $200 за акцию.',
        'Original price protection rules' => 'Первоначальные правила защиты курса',
        'Allows a player to price protect a corporation even if they sold shares of that corporation during the current SR.' => 'Игрок может защитить курс, даже если в этом фондовом раунде уже продавал акции компании.',
        'Original market' => 'Первоначальная биржа',
        'The stock market is as originally designed by Bill Dixon, identical to the market in 1832 and 1850.' => 'Используется биржа Bill Dixon, как в 1832 и 1850.',
      },
    )
  end
end
