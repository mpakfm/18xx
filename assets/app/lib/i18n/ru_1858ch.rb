# frozen_string_literal: true

require 'lib/i18n/ru_1858'

module Lib
  module I18n
    Ru1858CH = Ru1858Text.new(
      cards: {
        'NB' => 'P1. Доход — 14/21, номинал — 70. Домашние гексы — G4 и H5. Можно открыть железнодорожную компанию в Zürich.',
        'NOB' => 'P2. Доход — 24/36, номинал — 120. Домашние гексы — H3 и H5. Можно открыть железнодорожную компанию в Zürich.',
        'SCB' => 'P3. Доход — 23/35, номинал — 115. Домашние гексы — E4, F5 и G6. Можно открыть железнодорожную компанию в Basel.',
        'VSB' => 'P4. Доход — 21/32, номинал — 105. Домашние гексы — J5 и K4. Можно открыть железнодорожную компанию в St Gallen.',
        'LFB' => 'P5. Доход — 22/33, номинал — 110. Домашние гексы — C10 и D9. Можно открыть железнодорожную компанию в Lausanne.',
        'OS' => 'P6. Доход — 16/24, номинал — 80. Домашние гексы — A12 и B11. Можно открыть железнодорожную компанию в Genève.',
        'BSB' => 'P7. Доход — 20/30, номинал — 100. Домашний гекс — E8. Можно открыть железнодорожную компанию в Bern.',
        'BB' => 'P8. Доход — 12/18, номинал — 60. Домашний гекс — F9. Не даёт права открыть железнодорожную компанию.',
        'GB' => 'P9. Доход — 13/20, номинал — 65. Домашние гексы — H9 и H11. Не даёт права открыть железнодорожную компанию.',
        'BLB' => 'P10. Доход — 18/27, номинал — 90. Домашний гекс — H7. Можно открыть железнодорожную компанию в Luzern.',
        'EB' => 'P11. Доход — 11/17, номинал — 55. Домашний гекс — E6. Не даёт права открыть железнодорожную компанию.',
        'AFAI' => 'P12. Доход — 40, номинал — 135. Домашний гекс — I14. Можно открыть железнодорожную компанию в Lugano.',
        'JN' => 'P13. Доход — 25, номинал — 85. Домашний гекс — D7. Не даёт права открыть железнодорожную компанию.',
        'VZ' => 'P14. Доход — 22, номинал — 75. Домашние гексы — D13 и E12. Не даёт права открыть железнодорожную компанию.',
        'S' => 'P15. Доход — 22, номинал — 55. Домашний гекс — G14. Не даёт права открыть железнодорожную компанию.',
        'L' => 'P16. Доход — 26, номинал — 65. Домашний гекс — F11. Не даёт права открыть железнодорожную компанию.',
        'ChA' => 'P17. Доход — 24, номинал — 60. Домашний гекс — K8. Не даёт права открыть железнодорожную компанию.',
        'FOB' => 'P18. Доход — 28, номинал — 70. Домашние гексы — G12, H11 и I10. Не даёт права открыть железнодорожную компанию.',
      },
      labels: {
        'Yellow privates available' => 'Доступны жёлтые приватки',
        'The first batch of private companies can be auctioned' => 'На торги можно выставлять первую группу приваток.',
        'The first and second batches of private companies can be auctioned' => 'На аукцион можно выставлять первую и вторую группы приваток.',
        'Public companies available' => 'Открытие железнодорожных компаний',
        'Public companies can be started by buying the director\'s certificate' => 'Чтобы открыть компанию, купите директорский сертификат.',
        'Broad gauge track' => 'Широкая колея',
        'Only broad gauge track can be built' => 'Можно строить только широкую колею.',
        'Broad/metre gauge track' => 'Широкая и метровая колея',
        'Broad and metre gauge track can be built' => 'Можно строить широкую и метровую колею.',
        'Broad/metre/dual gauge track' => 'Широкая, метровая и совмещённая колея',
        'Broad, metre and dual gauge track can be built' => 'Доступны все три вида пути.',
        'All privates available' => 'Открыты все приватки',
        'Green privates can start' => 'Открываются зелёные приватки',
        'The second set of private companies becomes available' => 'В игру входит вторая группа приваток.',
        '5-share companies convert' => 'Конверсия компаний с пятью акциями',
        'All 5-share companies convert to 10-share companies' => 'Все компании из пяти акций становятся компаниями из десяти акций.',
        'Yellow/green private companies close' => 'Закрытие жёлтых и зелёных приваток',
        'The first private closure round takes place at the end of the operating round in which the first 5E/4M train is bought' => 'Первый раунд закрытия приваток проходит в конце операционного раунда, в котором куплен первый 5E/4M.',
        'SBB starts' => 'Открытие SBB',
        'The SBB starts operating' => 'SBB начинает работу.',
        'Blue privates can start' => 'Открытие синих приваток',
        'The third set of private companies becomes available' => 'Доступна третья группа приваток.',
        'Blue private companies close' => 'Закрытие синих приваток',
        'The second private closure round takes place at the end of the operating round in which the first 6E/5M train is bought' => 'Второй раунд закрытия приваток проходит в конце операционного раунда, в котором куплен первый 6E/5M.',
        'Yellow and green privates available' => 'Доступны жёлтые и зелёные приватки',
        'The first, second and third batches of private companies can be auctioned' => 'На аукцион можно выставлять все три группы приваток.',
        'Blue privates available' => 'Доступны синие приватки',
        'The third batch of private companies can be auctioned' => 'На аукцион можно выставлять третью группу приваток.',
        'Robot' => 'Игрок-робот',
        'Adds a robot player and the SBB national company.' => 'Добавляет игрока-робота и национальную компанию SBB.',
      },
    )
  end
end
