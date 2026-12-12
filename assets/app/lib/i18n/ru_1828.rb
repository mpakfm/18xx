# frozen_string_literal: true

module Lib
  module I18n
    module Ru1828
      CARDS = {
        'SVN' => 'Пока приваткой владеет игрок, гекс G19 заблокирован.',
        'StCT' => 'Пока приваткой владеет игрок, Sarnia (D10) заблокирован. После продажи железнодорожной компании доход приватки возрастает до $10.',
        'C&StL' => 'Пока приваткой владеет игрок, Burlington (B24) заблокирован. Компания-владелец может один раз бесплатно уложить тайл пути в B24 в любой момент своего операционного хода.',
        'D&H' => 'Пока приваткой владеет игрок, Scranton (F20) заблокирован. За $120 компания-владелец может уложить или улучшить тайл в F20 и при желании одновременно поставить там станцию.',
        'C&P' => 'Пока приваткой владеет игрок, Peterborough (C15) зарезервирован и заблокирован. Владелец может укладывать или улучшать тайлы на пути, соединённом с Peterborough. Вместо обычного дохода приватка выплачивает половину выручки маршрута поезда 2 от уложенного или улучшенного тайла.',
        'M&H' => 'Пока приваткой владеет игрок, D22 заблокирован. Владелец может обменять приватку на одну акцию любой компании с рынка или из первичного предложения.',
        'E&K' => 'Пока приваткой владеет игрок, Adrian & Ann Arbor (E7) заблокирован. Когда железнодорожная компания покупает приватку, она укладывает жёлтый тайл в E7. Один раз при обычном строительстве она также может за $20 уложить ещё один жёлтый тайл.',
        'C&A' => 'Пока приваткой владеет игрок, Philadelphia & Trenton (H22) заблокирован. Покупатель приватки получает 10% Pennsylvania Railroad (PRR).',
      }.freeze

      LABELS = {
        'Ensure Good Unsaleable Privates' => 'Гарантировать одну из приваток GT, NW или OSH',
        'At least one of GT, NW, or OSH must be in the game (recommended for newer players)' =>
          'В партии будет хотя бы одна из трёх приваток GT, NW или OSH. Рекомендуется для первых партий.',
        'Can Buy Companies' => 'Покупка приваток', 'All corporations can buy companies from players' => 'Все компании могут покупать приватки у игроков.',
        'Companies Close' => 'Закрытие приваток', 'All companies unless otherwise noted are discarded from the game' => 'Все приватки закрываются, кроме тех, для которых указано исключение.',
        'Green phase pars' => 'Номиналы зелёной фазы', '$86 and $94 par prices are now available' => 'Теперь можно выбрать номинал $86 или $94.',
        'Blue phase pars' => 'Номинал синей фазы', '$105 par price is now available' => 'Теперь можно выбрать номинал $105.',
        'Brown phase pars' => 'Номинал коричневой фазы', '$120 par price is now available' => 'Теперь можно выбрать номинал $120.',
        'Unparred corporations removed' => 'Удаление компаний без номинала',
        'All unparred corporations are removed at the beginning of next stock round. Blocking tokens placed in home stations.' =>
          'В начале следующего фондового раунда удалите компании, которым ещё не назначили номинал. Их домашние станции займут блокирующие жетоны.',
        'Place a free track tile at B24 any time during the corporation\'s operations.' => 'Бесплатно уложить тайл в B24 в любой момент операционного хода компании.',
        'Arrange Trains Between Shells' => 'Распределите поезда между дорогами объединённой системы',
        'Choose Corporation Par Value' => 'Выберите номинал компании', 'Choose token to remove' => 'Выберите станцию для удаления',
        'Coal Marker' => 'Угольный жетон', 'Buy Coal Marker ($120)' => 'Купить угольный жетон за $120',
        'Merger - Choose odd share to retain for trading up' => 'Слияние. Выберите непарную акцию, которую оставите для обмена с доплатой.',
        'Merger - Trade up or sell share' => 'Слияние. Обменяйте акцию с доплатой или продайте её.',
        'Choose player' => 'Выберите игрока', 'Choose share' => 'Выберите акцию',
      }.freeze

      def self.description(company)
        return CARDS[company.id] if CARDS.key?(company.id)
        return unless %w[CPR GT IC MC MP NKP NW OSH].include?(company.id)

        "Покупатель получает 30% #{company.name} (#{company.id}) и назначает номинал. Железнодорожные компании не могут купить эту приватку. Она закрывается, когда #{company.id} приобретает поезд."
      end

      def self.label(text)
        exact = LABELS[text]
        return exact if exact

        case text
        when /\AMerger - Select corporation to merge with (.+)\z/
          "Слияние. Выберите компанию для объединения с #{Regexp.last_match(1)}."
        when /\AMerger - Trade (.+) share for (.+) share\z/
          "Слияние. Обменяйте акцию #{Regexp.last_match(1)} на акцию #{Regexp.last_match(2)}."
        when /\APlace token for (.+)\z/ then "Поставить станцию #{Regexp.last_match(1)}"
        when /\AExchange \((.+)\)\z/ then "Обменять (#{Regexp.last_match(1)})"
        when /\ASell \((.+)\)\z/ then "Продать (#{Regexp.last_match(1)})"
        end
      end
    end
  end
end
