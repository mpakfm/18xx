# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    class Ru1858Text < RuGameText
      def description(company)
        if (match = /\A(P\d+)\. Home hex(?:es are| is) (.+?)\. Cannot be purchased in this game\.\z/.match(company.desc.to_s))
          homes = match[2].gsub(' and ', ' и ')
          label = company.desc.include?('Home hexes') ? 'Домашние гексы' : 'Домашний гекс'
          return "#{match[1]}. #{label} — #{homes}. В этой партии купить дорогу нельзя."
        end

        super
      end
    end

    Ru1858 = Ru1858Text.new(
      cards: {
        'H&G' => 'P1. Доход — 10, номинал — 30. Не даёт права открыть железнодорожную компанию или обменять приватку на акцию.',
        'B&M' => 'P2. Доход — 23/35, номинал — 115. Домашний гекс — O8. Позволяет открыть железнодорожную компанию в Barcelona.',
        'M&A' => 'P3. Доход — 25/38, номинал — 125. Домашние гексы — H11 и H13. Позволяет открыть железнодорожную компанию в Madrid.',
        'P&L' => 'P4. Доход — 22/33, номинал — 110. Домашние гексы — B9 и B11. Позволяет открыть железнодорожную компанию в Porto.',
        'V&J' => 'P5. Доход — 20/30, номинал — 100. Домашний гекс — L13. Позволяет открыть железнодорожную компанию в Valencia.',
        'R&T' => 'P6. Доход — 12/18, номинал — 60. Домашний гекс — N9. Не даёт права открыть железнодорожную компанию.',
        'L&C' => 'P7. Доход — 18/27, номинал — 90. Домашние гексы — A14 и B13. Позволяет открыть железнодорожную компанию в Lisboa.',
        'M&V' => 'P8. Доход — 24/36, номинал — 120. Домашние гексы — G8, G10 и H11. Позволяет открыть железнодорожную компанию в Madrid или Valladolid.',
        'M&Z' => 'P9. Доход — 19/29, номинал — 95. Домашние гексы — I10, J9, K8 и L7. Позволяет открыть железнодорожную компанию в Zaragoza.',
        'C&S' => 'P10. Доход — 21/32, номинал — 105. Домашние гексы — E18, F17 и G18. Позволяет открыть железнодорожную компанию в Sevilla или Córdoba.',
        'SJ&C' => 'P11. Доход — 14/21, номинал — 70. Домашние гексы — E18 и E20. Позволяет открыть железнодорожную компанию в Sevilla или Cádiz.',
        'Z&P' => 'P12. Доход — 16/24, номинал — 80. Домашние гексы — K4, K6 и L7. Позволяет открыть железнодорожную компанию в Zaragoza.',
        'C&B' => 'P13. Доход — 15/23, номинал — 75. Домашний гекс — I2. Позволяет открыть железнодорожную компанию в Bilbao.',
        'C&M' => 'P14. Доход — 17/26, номинал — 85. Домашние гексы — G18 и G20. Позволяет открыть железнодорожную компанию в Córdoba или Málaga.',
        'M&C' => 'P15. Доход — 14/21, номинал — 70. Домашние гексы — K18 и L19. Позволяет открыть железнодорожную компанию в Murcia.',
        'A&S' => 'P16. Доход — 16/24, номинал — 80. Домашние гексы — G4 и H3. Позволяет открыть железнодорожную компанию в Santander.',
        'B&CR' => 'P17. Доход — 13/20, номинал — 65. Домашние гексы — D15, E14 и F15. Не даёт права открыть железнодорожную компанию.',
        'S&C' => 'P18. Доход — 30, номинал — 100. Домашние гексы — C2 и C4. Позволяет открыть железнодорожную компанию в La Coruña.',
        'M&S' => 'P19. Доход — 27, номинал — 90. Домашний гекс — F9. Не даёт права открыть железнодорожную компанию.',
        'CM&P' => 'P20. Доход — 40, номинал — 135. Домашние гексы — D13, E12, F13, G12 и H11. Позволяет открыть железнодорожную компанию в Madrid.',
        'O&V' => 'P21. Доход — 33, номинал — 110. Домашние гексы — B5 и C4. Позволяет открыть железнодорожную компанию в Vigo.',
        'L&G' => 'P22. Доход — 36, номинал — 120. Домашние гексы — F1, F3 и F5. Позволяет открыть железнодорожную компанию в Gijón.',
      },
      labels: {
        'Approve or deny exchange request' => 'Одобрите или отклоните запрос на обмен',
        'Allow exchange' => 'Разрешить обмен',
        'Do not allow exchange' => 'Отклонить обмен',
        'Exchange Private Companies' => 'Обмен приваток',
        'Do not place station token' => 'Пропустить установку станции',
        'Green privates can start' => 'Открываются зелёные приватки',
        'The second set of private companies becomes available' => 'В игру входит вторая группа приваток.',
        '5-share companies convert' => 'Конверсия компаний с пятью акциями',
        'All 5-share companies convert to 10-share companies' => 'Все компании из пяти акций становятся компаниями из десяти акций.',
        'Private companies close' => 'Закрытие приваток',
        'The private closure round takes place at the end of the operating round in which the first 5E/4M train is bought' => 'Раунд закрытия приваток проходит в конце операционного раунда, в котором куплен первый поезд 5E/4M.',
        'Yellow privates available' => 'Доступны жёлтые приватки',
        'The first batch of private companies can be auctioned' => 'На торги можно выставлять первую группу приваток.',
        'All privates available' => 'Доступны все приватки',
        'The first and second batches of private companies can be auctioned' => 'На торги можно выставлять обе группы приваток.',
        'Public companies available' => 'Открытие железнодорожных компаний',
        'Public companies can be started by buying the director\'s certificate' => 'Чтобы открыть компанию, купите директорский сертификат.',
        'Broad gauge track' => 'Широкая колея',
        'Only broad gauge track can be built' => 'Можно строить только широкую колею.',
        'Broad/metre gauge track' => 'Широкая и метровая колея',
        'Broad and metre gauge track can be built' => 'Можно строить широкую и метровую колею.',
        'Broad/metre/dual gauge track' => 'Широкая, метровая и совмещённая колея',
        'Broad, metre and dual gauge track can be built' => 'Доступны все три вида пути.',
        'Quick start, set A' => 'Быстрый старт, набор A',
        'The yellow private companies are given to players in randomly assigned batches, instead of being auctioned.' => 'Жёлтые приватки раздаются игрокам случайными комплектами без аукциона.',
        'Quick start, set B' => 'Быстрый старт, набор B',
        'Different sets of private companies for four players in the quick start variant.' => 'Для четырёх игроков в быстром старте используются другие комплекты приваток.',
      },
    )
  end
end
