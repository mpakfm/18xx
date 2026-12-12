# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru18CO = RuGameText.new(
      cards: {
        'IMC' => 'Для компании-владельца доход от жетонов шахт удваивается. Если приваткой владеет компания, она закрывается при покупке первого поезда 6, иначе — при покупке первого поезда 5.',
        'GJGR' => 'В любой момент своего хода компания-владелец может дополнительно к обычной укладке улучшить жёлтый посёлок до зелёного города. Поездам компании не нужно иметь доступ к этому гексу. Приватка закрывается после применения или при покупке поезда 5.',
        'DNP' => 'Компания-владелец может вернуть жетон станции на свой планшет и получить деньги за крайнее правое свободное место жетона. Это самое дорогое свободное место. На карте должна остаться хотя бы одна станция компании. Приватка закрывается после применения или при покупке поезда 5.',
        'Toll' => 'Компания-владелец получает скидку $20 на укладку тайлов. Закрывается при покупке поезда 5.',
        'LNPW' => 'На шаге строительства компания-владелец может дополнительно бесплатно уложить один жёлтый тайл. Приватка закрывается после применения или при покупке поезда 5.',
        'DPRT' => 'Покупатель сразу получает одну акцию Denver Pacific Railroad, Colorado and Southern Railroad, Kansas Pacific Railway или Colorado Midland Railway. При покупке президентского сертификата соответствующая компания получает номинал этой акции. Приватка закрывается при покупке поезда 5.',
        'DRGR' => 'Покупатель становится президентом Durango and Silverton Narrow Gauge, которая немедленно запускается. Приватка закрывается при первом рейсе DSNG или покупке поезда 5. Железнодорожные компании не могут купить приватку. Её стоимость не входит в итоговый капитал игрока.',
      },
      labels: {
        'Moving Bid Auction for Companies' => 'Аукцион приваток с переносом ставок',
        'Redeem Shares' => 'Выкупить акции',
        'Skip Redeem' => 'Пропустить выкуп',
        'Mines Close' => 'Закрытие шахт',
        'Mine tokens removed from board and corporations' => 'Уберите жетоны шахт с карты и планшетов компаний.',
        'President\'s Choice Triggered' => 'Выбор президента',
        'President\'s choice round will occur at the beginning of the next Stock Round' => 'В начале следующего фондового раунда проходит раунд выбора президентов.',
        'Remove Reservations' => 'Снятие резервов',
        'Home stations are no longer reserved for unparred corporations.' => 'Домашние станции компаний без назначенного номинала больше не зарезервированы.',
        'Reduced Tile Lay' => 'Одна укладка',
        'Corporations place only one tile per OR.' => 'За операционный раунд компания укладывает только один тайл.',
        'Corporate Shares Open' => 'Открытая продажа акций компаний',
        'All corporate shares are available for any player to purchase.' => 'Любой игрок может купить любые доступные акции из портфелей компаний.',
        'Closable Corporations' => 'Компании без домашней станции',
        'Unparred corporations are removed if there is no station available to place their home token. Parring a corporation restores its home token reservation.' => 'Если места для домашней станции не осталось, компанию без номинала убирают. При назначении номинала место снова резервируется.',
        'Priority Order Pass' => 'Приоритет по порядку пасов',
        'Priority is awarded in pass order in both Auction and Stock Rounds.' => 'В аукционе и фондовом раунде приоритет определяется порядком пасов.',
        'Pay Per Trash' => 'Продажа каждой акции по своему курсу',
        'Selling multiple shares before a corporation\'s first Operating Round returns the amount listed in each movement down on the market, starting at the current share price.' => 'До первого операционного хода компании за каждую следующую продаваемую акцию платят по следующей клетке вниз, начиная с текущего курса.',
        'Major Investors' => 'Крупные инвесторы',
        'The Presidency cannot be transferred to another player during Corporate Share Buying.' => 'При покупке акций от имени компании президентство не может перейти другому игроку.',
      },
    )
  end
end
