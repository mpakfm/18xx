# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1832 = RuGameText.new(
      cards: {
        'P1' => 'Особых свойств нет.',
        'P2' => 'В шаг установки станции компания-владелец может дополнительно поместить жетон $10 в любой город вне побережья Atlantic или Gulf Coast.',
        'P3' => 'На шаге установки станции дополнительно поместите портовый жетон в любой прибрежный город с якорем. Для компании-владельца его доход увеличивается на $20, для остальных — на $10.',
        'P4' => 'Инвесторы из London оплачивают игроку одну акцию по его выбору в любой только что открытой компании. Когда эта компания впервые выплатит дивиденды, London Investment закроется.',
        'P5' => 'Компания-владелец бесплатно получает угольный жетон. Другие компании, соединившиеся с Coalfields, могут в свой операционный ход купить оставшийся жетон за $80. Из них $40 получает компания-владелец приватки.',
        'P7' => 'Покупатель получает президентский сертификат Central of Georgia Railway и немедленно устанавливает номинал CG.',
        'P6' => 'Разрешает заложить один поезд или установленный жетон. Сумма займа — от половины до двойной стоимости имущества. В начале каждого операционного хода компания платит 10% процентов, если может. Погашение стоит от половины до полной стоимости имущества. Одновременно возможен один залог. Приватка приносит $10 только при непогашенном залоге. Переживает первый поезд 5. После первого поезда 6 продать её нельзя. На конец игры стоит $100.',
      },
      labels: {
        'Companies become buyable' => 'Открытие покупки приваток',
        'Interplayer Company Buy' => 'Продажа приваток между игроками',
        'Companies can be bought between players' => 'Игроки могут покупать приватки друг у друга.',
        'All companies may now be bought in by corporation' => 'Железнодорожные компании могут покупать доступные приватки.',
        'Remove Tokens' => 'Снятие жетонов',
        'Remove private company tokens' => 'Уберите жетоны приваток.',
        'Final Merger Chance' => 'Последняя возможность слияния',
        'Last opportunity for mergers and takeovers' => 'Последняя возможность провести слияние или поглощение.',
        'Remove Key West Token' => 'Снятие жетона Key West',
        'FECR loses the Key West' => 'FECR теряет Key West.',
        'All companies may now be bought in by corporations' => 'Компании теперь могут покупать приватки.',
        'The West Virginia Coalfields private company can be bought in for up to face value from the owning player' => 'West Virginia Coalfields можно купить у игрока-владельца по цене до номинала.',
        '$400 Finish' => 'Конец при $400',
        'Game ends immediately when any corporation\'s share price reaches $400.' => 'Партия немедленно завершается, если курс любой компании достигает $400.',
        'Diesels' => 'Дизели',
        '8- and 10-trains are removed. 12-trains become 1830-style Diesels available after the first 6-train. A train may be traded in on a Diesel for a $300 credit. 5-trains are permanent.' => 'Убираются поезда 8 и 10. Вместо 12 используются дизели как в 1830. Они доступны после первого поезда 6. Сдача поезда даёт скидку $300 на дизель. Поезда 5 постоянные.',
        'Southern Bank' => 'Банк Southern Bank',
        'Adds P6, the Southern Bank private company. Starting capital increases to $2400 divided by the number of players. This private currently does not do anything special except give revenue of $10 per round.' => 'Добавляет приватку P6 Southern Bank. Начальные деньги — $2400 на всех поровну. P6 позволяет закладывать имущество и приносит $10 за раунд при действующем залоге.',
        'Historical Order' => 'Исторический порядок',
        'Corporations must start in historical order. A corporation\'s 6th share may not be purchased until all predecessor corporations have sold 6 shares.' => 'Компании открываются в историческом порядке. Шестую акцию компании можно купить, когда у всех её предшественниц продано по шесть акций.',
        'No Mergers' => 'Без слияний',
        'Disables all merger rules.' => 'Отключает правила слияний.',
      },
    )
  end
end
