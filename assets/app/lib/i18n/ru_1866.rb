# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1866 = RuGameText.new(
      cards: {
        'C1' => 'Концессия на национальную компанию Great Britain. Закрывается при реализации права покупки компании или при обязательном обмене в начале фазы 5.',
        'C2' => 'Концессия на национальную компанию France. Закрывается при реализации права покупки компании или при обязательном обмене в начале фазы 5.',
        'C3' => 'Концессия на национальную компанию Austro-Hungarian Empire. Закрывается при реализации права покупки компании или при обязательном обмене в начале фазы 5.',
        'C4' => 'Концессия на национальную компанию Benelux. Закрывается при реализации права покупки компании или при обязательном обмене в начале фазы 5.',
        'C5' => 'Концессия на национальную компанию Spain. Закрывается при реализации права покупки компании или при обязательном обмене в начале фазы 5.',
        'C6' => 'Концессия на национальную компанию Switzerland. Закрывается при реализации права покупки компании или при обязательном обмене в начале фазы 5.',
        'M1' => 'Сертификат президента малой национальной компании Prussia (50%). Города — Gdansk (E25), Berlin (F22) и Düsseldorf (H14).',
        'M2' => 'Сертификат президента малой национальной компании Hannover (50%). Города — Hamburg (E17), Lubeck (E19) и Hannover (F18).',
        'M3' => 'Сертификат президента малой национальной компании Bavaria (50%). Город — Munich (K19).',
        'M4' => 'Сертификат президента малой национальной компании Württemberg (50%). Города — Frankfurt (I15) и Stuttgart (K15).',
        'M5' => 'Сертификат президента малой национальной компании Saxony (50%). Города — Leipzig (H20) и Dresden (I23).',
        'M6' => 'Сертификат президента малой национальной компании Kgdm 2 Sicilies (50%). Города — Bari (S23), Naples (T20), Palermo (V18) и Catania (V20).',
        'M7' => 'Сертификат президента малой национальной компании Sardinia (50%). Города — Turin (N12), Genoa (O13) и Cagliari (T12).',
        'M8' => 'Сертификат президента малой национальной компании Lombardy-Venetia (50%). Города — Milan (N14), Venice (N18) и Bologna (P18).',
        'M9' => 'Сертификат президента малой национальной компании Papal States (50%). Города — San Marino (Q19) и Rome (R18).',
        'M10' => 'Сертификат президента малой национальной компании Tuscany (50%). Город — Florence (Q17).',
        'ST1' => 'Купите жетон очередности в фондовом раунде. T — верхний ряд, M — средний, B — нижний.',
        'ST2' => 'Купите жетон очередности в фондовом раунде. T — верхний ряд, M — средний, B — нижний.',
        'ST3' => 'Купите жетон очередности в фондовом раунде. T — верхний ряд, M — средний, B — нижний.',
        'ST4' => 'Купите жетон очередности в фондовом раунде. T — верхний ряд, M — средний, B — нижний.',
        'ST5' => 'Купите жетон очередности в фондовом раунде. T — верхний ряд, M — средний, B — нижний.',
        'ST6' => 'Купите жетон очередности в фондовом раунде. T — верхний ряд, M — средний, B — нижний.',
      },
      labels: {
        'Buy trains' => 'Покупка поездов',
        'Can buy trains from other corporations' => 'Компании могут покупать поезда друг у друга.',
        'Green ferries' => 'Зелёные паромы',
        'The green ferry lines opens up.' => 'Открываются зелёные паромные линии.',
        'Brown ferries' => 'Коричневые паромы',
        'The brown ferry lines opens up.' => 'Открываются коричневые паромные линии.',
        'Formation' => 'Образование национальных компаний',
        'Forced formation of Major Nationals. Order of forming is: Switzerland, Spain, Benelux, Austro-Hungarian Empire, Italy, France, Germany, Great Britain.' => 'Обязательное образование крупных национальных компаний в порядке Switzerland, Spain, Benelux, Austro-Hungarian Empire, Italy, France, Germany, Great Britain.',
        'Transit Hub' => 'Пересадочный узел',
        'Transit Hub Infrastructure available for purchase. The Transit Hub (H) gives the value of one tokened city on the route to the treasury.' => 'Можно купить пересадочный узел H. Банк платит в кассу стоимость одного города маршрута с жетоном компании.',
        'Palace Car' => 'Салон-вагон',
        'Palace Car Infrastructure available for purchase. The palace car gives £10 to the corporate treasury for each town visited by one train. Does not work with E-trains.' => 'Можно купить салон-вагон. Компания получает в кассу £10 за каждый посёлок на маршруте одного поезда. К поездам E не применяется.',
        'Mail' => 'Почта',
        'Mail infrastructure available for purchase. The Mail counts the sum value of the start and end tokened cities of a route and gives this value to the treasury.' => 'Можно купить почтовую инфраструктуру. Она приносит в кассу сумму доходов начального и конечного городов маршрута с жетонами компании.',
        'Convert Corporation' => 'Преобразование компании',
        'Corporations can convert from 5 shares to 10 shares.' => 'Компания с пятью акциями может перейти на десять акций.',
        'Convert Major National' => 'Образование крупной национальной компании',
        'President of PRU and K2S can form Germany or Italy Major National.' => 'Президент PRU или K2S может образовать крупную национальную компанию Germany или Italy соответственно.',
        'CES' => 'Сценарий Центральной Европы',
        'Central Europe Scenario (BNL CH AHE DE IT)' => 'В игре участвуют BNL, CH, AHE, DE и IT.',
      },
    )
  end
end
