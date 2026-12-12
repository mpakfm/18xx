# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1880Romania = RuGameText.new(
      cards: {
        'P1' => 'Закройте приватку в любой момент. Банк платит L20 игроку-владельцу или L40 в кассу одной из его компаний.',
        'P2' => 'В жёлтой фазе все компании владельца могут строить к жёлтой границе и через неё. За каждое построенное до коммунистической фазы соединение через границу владелец получает L20.',
        'P3' => 'Скидка L20 на рельеф каждого горного гекса.',
        'P4' => 'В любой момент поместите постоянный жетон +10 в порт Danube с синим якорем. Гекс приносит на L10 больше всем компаниям владельца и его иностранному инвестору. Приватка при этом остаётся открытой.',
        'P5' => 'Передайте тендер +1 компании. Иностранного инвестора выбирать нельзя. Тендер остаётся у компании до конца игры и не списывается. Каждый раунд его можно назначить тому же или другому поезду, включая восстановленный поезд 2. Приватка закрывается при продаже или экспорте первого 3+3.',
        'P6' => 'В любой момент обменяйте приватку на разрешение строить в двух последовательных фазах. Сразу назначьте разрешение компании и сбросьте приватку.',
        'P7' => 'При покупке или экспорте первого 3+3 обменяйте приватку на поезд 3+3 и немедленно передайте его компании. Если она превысила лимит, сама выбирает, какие поезда убрать.',
        'P8' => 'Покупатель получает президентский сертификат TR (20%) и разрешение строить в фазах A, B и C. TR получает скидку L10 на рельеф каждого горного гекса.',
      },
      labels: {
        '30% to Float' => 'Запуск при 30%',
        '40% to Float' => 'Запуск при 40%',
        '60% to Float' => 'Запуск при 60%',
        'B Permit' => 'Разрешение B',
        'Only corporations with a B building permit can build track' => 'Строить путь могут только компании с разрешением B.',
        'C Permit' => 'Разрешение C',
        'Only corporations with a C building permit can build track' => 'Строить путь могут только компании с разрешением C.',
        'D Permit' => 'Разрешение D',
        'Only corporations with a D building permit can build track' => 'Строить путь могут только компании с разрешением D.',
        'All 10 shares are available' => 'Доступны все 10 акций',
        'Players can now buy all 10 shares' => 'Теперь игроки могут купить все 10 акций компании.',
        'Corporations receive capital' => 'Доплата капитала',
        'Corporations with 5 shares sold receive the rest of their capital' => 'Компании, у которых продано пять акций, получают остаток капитала.',
        'Can buy trains' => 'Покупка поездов между компаниями',
        'Corporations can buy trains from other corporations owned by the same player' => 'Компании одного игрока могут покупать поезда друг у друга.',
        'Token Cost Doubled' => 'Жетоны станций вдвое дороже',
        'Tokens cost twice as much to place' => 'Стоимость установки станций удваивается.',
        'Communist Takeover' => 'Приход коммунистов к власти',
        'No share price movement, no sales by director, no private payouts, foreign investors do not operate' => 'Курсы акций фиксируются. Директора не могут продавать акции, приватки не платят доход, иностранные инвесторы пропускают операционные ходы.',
        'Stock Exchange Reopens' => 'Биржа снова открыта',
        'Normal share price movement, director may sell shares' => 'Возобновляется обычное движение курсов. Директора снова могут продавать акции.',
        'Signal End Game' => 'Начался отсчёт до конца партии',
        'Corporation must sell 30% of shares to float' => 'Для запуска компании нужно продать 30% акций.',
        'Corporation must sell 40% of shares to float' => 'Для запуска компании нужно продать 40% акций.',
        'Corporation must sell 60% of shares to float' => 'Для запуска компании нужно продать 60% акций.',
        'Game ends 3 ORs after purchase/export of last 6E train' => 'Партия завершается через три операционных раунда после покупки или экспорта последнего 6E.',
        'Open Borders' => 'Открытие границ',
        'Borders are opened, owner of P2 Consorţiu still receives payment for crossings' => 'Границы открыты. Владелец P2 Consorţiu продолжает получать деньги за пересечения.',
        'Remove Borders' => 'Устранение границ',
        'Borders are removed entirely' => 'Границы полностью снимаются.',
        'Kingdom of Romania' => 'Королевство Румыния',
        'Regatul României map' => 'Карта Regatul României.',
        'Transylvania' => 'Трансильвания',
        'Transylvania map' => 'Карта Transylvania.',
      },
    )
  end
end
