# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1880 = RuGameText.new(
      cards: {
        'P0' => 'Когда куплен последний поезд 2+2, 3 или 3+3, владельцу доступна разовая выплата соответственно 40, 70 или 100.',
        'P1' => 'Особых свойств нет.',
        'P2' => 'Все компании владельца могут бесплатно использовать любые паромы.',
        'P3' => 'Для всех компаний владельца доход Taiwan увеличивается на 20.',
        'P4' => 'Все компании владельца получают скидку ¥20 на укладку тайла в речном гексе.',
        'P5' => 'Даёт одной компании владельца разрешение на строительство в фазе D.',
        'P6' => 'Владелец получает директорский сертификат BCR (20%). BCR всегда может укладывать по два жёлтых тайла.',
        'P7' => 'В операционный ход одной из своих компаний владелец может обменять Rocket of China на доступный в депо поезд для этой компании. Если право ещё не использовано, обмен на вторую «4» обязателен.',
      },
      labels: {
        'Rocket of China Train Purchase' => 'Выбор поезда для Rocket of China',
        'Foreign investor merge' => 'Присоединение иностранного инвестора',
        'Draft One Foreign Investor Each' => 'Каждый игрок выбирает одного иностранного инвестора',
        'Assign Jeme Tien Yow Engineer Office' => 'Назначить Jeme Tien Yow Engineer Office',
        'Exchange for Rocket of China' => 'Обмен Rocket of China',
        '30% to Float' => 'Порог запуска — 30%',
        'Corporation\'s President must own 30% or corporation sold out to float' => 'Для запуска президент должен владеть 30% либо все акции компании должны быть раскуплены.',
        '40% to Float' => 'Порог запуска — 40%',
        'Corporation\'s President must own 40% or corporation sold out to float' => 'Для запуска президент должен владеть 40% либо все акции компании должны быть раскуплены.',
        '60% to Float' => 'Порог запуска — 60%',
        'Corporation\'s President must own 60% or corporation sold out to float' => 'Для запуска президент должен владеть 60% либо все акции компании должны быть раскуплены.',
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
        'Signal End Game' => 'Начало финала',
        'Game ends 3 ORs after purchase of last 8 train' => 'Партия завершится через три операционных раунда после покупки последнего поезда 8.',
      },
    )
  end
end
