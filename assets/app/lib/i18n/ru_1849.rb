# frozen_string_literal: true

module Lib
  module I18n
    module Ru1849
      PRIVATES = {
        'SCE' => 'Пока приваткой владеет игрок, гекс Acireale (G13) заблокирован.',
        'SIGI' => 'В свой операционный ход компания-владелец платит половину стоимости за укладку или улучшение ' \
                  'стандартной колеи в горах, на холмах и на пересечённой местности. Для узкой колеи действует обычная цена.',
        'CNM' => 'В свой операционный ход компания-владелец может закрыть приватку и положить жетон +L.20 в любой порт. ' \
                 'До конца партии этот порт приносит поставившей жетон компании на L.20 больше.',
        'SMS' => 'В свой операционный ход компания-владелец может закрыть приватку и использовать свои шаги укладки ' \
                 'пути и установки станции в одном прибрежном городе. Можно выбрать любой город, кроме Caltanissetta ' \
                 'и Ragusa, даже без соединения со своей сетью. Там можно уложить или улучшить тайл, установить станцию ' \
                 'или сделать и то и другое. Остальные правила укладки и установки станции действуют.',
        'RSA' => 'Железнодорожная компания не может купить эту приватку. Приватка закрывается, когда связанная с ней ' \
                 'компания покупает первый поезд. Если компания закроется раньше, приватка продолжит работать до ' \
                 'общего закрытия приваток в начале фазы 12H.',
      }.freeze

      LABELS = {
        'Delay IFT' => 'Отложить открытие IFT',
        'IFT may not be one of the first three corporations (recommended for newer players)' =>
          'IFT не может оказаться среди первых трёх компаний в очереди открытия. Рекомендуется для первых партий.',
        'Reduced corps at 4 players' => 'Пять компаний для четверых',
        'Six corporations are recommended in a 4-player game, but it is possible to play with five' =>
          'Для четырёх игроков рекомендуются шесть компаний. Эта опция оставляет пять.',
        'Buy tokens' => 'Покупка станций',
        'Corporations can buy station tokens from other corporations' => 'Компании могут покупать станции друг у друга.',
        'Bonds' => 'Облигации',
        'Corporations have a single L.500 bond they can issue' => 'Каждая компания может выпустить одну облигацию номиналом L.500.',
        'Electric Dreams' => 'Электрификация (Electric Dreams)',
        'Adds E-trains that run infinite distance on broad track and double select cities' =>
          'Электропоезда E могут проходить любое расстояние по стандартной и совмещённой колее. ' \
          'Для них удваивается доход в Messina, Palermo, Catania и Siracusa.',
        'Electric Dreams variant requires the Bonds and Buy Tokens variants as well.' =>
          'Для электрификации включите обе опции «Облигации» и «Покупка станций».',
        'Choose Corporation Par Value' => 'Выберите номинал акции компании',
        'Choose home token location' => 'Выбор домашней станции',
        'Place Home Token' => 'Установите домашнюю станцию',
        'When this corporation floats, president must select location for its home token among ' \
        'Caltanissetta (H8), Messina (B14), Ragusa (M11), Terranova (M9) or Trapani (C1). ' \
        'If no token slots are available in these cities, AFG cannot be started.' =>
          'При запуске AFG президент выбирает город для домашней станции: Caltanissetta (H8), Messina (B14), ' \
          'Ragusa (M11), Terranova (M9) или Trapani (C1). Если во всех пяти городах места заняты, AFG пока нельзя открыть.',
        'Lay/upgrade and/or teleport on any coastal city' => 'Укладка пути и установка станции в прибрежном городе',
        'SMS Teleport' => 'Действие SMS в прибрежном городе',
        'Close SMS to optionally lay/upgrade and/or token on any coastal city' =>
          'Закрыть SMS, чтобы в прибрежном городе уложить или улучшить тайл, установить станцию или сделать и то и другое',
        'Close SMS' => 'Закрыть SMS',
        'Must place token on SMS hex' => 'Поставьте станцию в гексе, выбранном для SMS.',
        'Buy a Token From Another Corporation' => 'Покупка станции у другой компании',
        'Cannot replace token' => 'Эту станцию нельзя заменить.',
        "Cannot buy other corporation's home token" => 'Нельзя купить домашнюю станцию другой компании.',
        'Insufficient cash for token' => 'В кассе не хватает денег на покупку станции.',
        'No token available to place' => 'У компании нет свободного жетона станции.',
        'E-Token' => 'E-жетон',
        'Buy E-Token' => 'Покупка E-жетона',
        'E-Token allows the purchase of E-Trains' => 'E-жетон даёт компании право покупать электропоезда E',
        'Cannot buy E-token' => 'Компания не может купить E-жетон.',
        'Issue Bond' => 'Выпустить облигацию',
        'Repay Bond' => 'Погасить облигацию',
        'Cannot issue bond' => 'Компания не может выпустить облигацию.',
        'Issued Bond' => 'Выпущенная облигация',
        'Emergency Money Raising' => 'Сбор средств на погашение долга',
        'Bankruptcy Choice' => 'Выбор при банкротстве',
        'Bankruptcy Decision' => 'Как поступить при банкротстве',
        'Leave game' => 'Выйти из партии',
        'Presidency Swap Choice' => 'Обмен сертификатов при смене президента',
        'Swap for Presidency' => 'Какие сертификаты получить за президентский',
        'Two 10% certs' => 'Два сертификата по 10%',
        'One 20% cert' => 'Один сертификат на 20%',
        'Issue or Redeem Shares' => 'Выпуск или выкуп акций',
        'Skip (Issue/Redeem)' => 'Пропустить выпуск и выкуп акций',
        '144 Par Available' => 'Доступен номинал L.144',
        'Corporations may now par at 144 (in addition to 67 and 100)' =>
          'Компании можно открывать по номиналам L.67, L.100 и L.144.',
        '216 Par Available' => 'Доступен номинал L.216',
        'Corporations may now par at 216 (in addition to 67, 100, and 144)' =>
          'Компании можно открывать по номиналам L.67, L.100, L.144 и L.216.',
        'Messina Earthquake' => 'Землетрясение в Messina',
        'Messina (B14) downgraded to yellow, tokens removed from game. Cannot be upgraded until after next stock round' =>
          'Messina (B14) возвращается к жёлтому тайлу. Все жетоны станций в городе выходят из игры. ' \
          'Снова улучшить тайл можно после следующего фондового раунда.',
        'Cross-buy Station Tokens' => 'Открывается покупка станций',
        'Corporations may now buy station tokens from other corporations' => 'Теперь компании могут покупать станции друг у друга.',
        'Bonds Available' => 'Доступны облигации',
        'Corporations can issue a single L.500 bond, with L.50 interest per OR' =>
          'Каждая компания может выпустить одну облигацию на L.500. Проценты за каждый операционный раунд составляют L.50.',
        'E-Tokens Available' => 'Доступны E-жетоны',
        'Corporations can buy E-tokens to allow the purchase of E-Trains' =>
          'Теперь компания может купить E-жетон, чтобы получить право на покупку электропоездов E.',
        'Companies Close' => 'Закрытие приваток',
        'All companies unless otherwise noted are discarded from the game' =>
          'Все приватки выходят из игры, кроме тех, для которых указано исключение.',
        'Can Buy Companies' => 'Покупка приваток',
        'All corporations can buy companies from players' => 'Железнодорожные компании могут покупать приватки у игроков.',
        'Blue Zone Available' => 'Открыта синяя зона биржи',
        'Corporation share prices can enter the blue zone' => 'Биржевые маркеры компаний могут входить в синюю зону.',
        'White Revenues' => 'Доход по белому значению',
        'Gray Revenues' => 'Доход по серому значению',
        'Black Revenues' => 'Доход по чёрному значению',
        'Gray locations use white revenue values' => 'На серых гексах берите доход, указанный на белом фоне.',
        'Gray locations use gray revenue values' => 'На серых гексах берите доход, указанный на сером фоне.',
        'Gray locations use black revenue values' => 'На серых гексах берите доход, указанный на чёрном фоне.',
        'Corporation closes' => 'Компания закрывается',
        'End game trigger' => 'Начало отсчёта до конца партии',
        'Can only enter during phase 16' => 'Вход доступен только в фазе 16H',
        'Yellow phase par' => 'Номинал жёлтой фазы',
        'Green phase par' => 'Номинал зелёной фазы',
        'Brown phase par' => 'Номинал коричневой фазы',
        'Dividend 0 or withheld' => 'Нулевой дивиденд или вся выручка оставлена в кассе',
        'Dividend < share price' => 'Дивиденд меньше курса акции',
        'Dividend ≥ share price' => 'Дивиденд не меньше курса акции',
        'Corporation sold out at end of SR' => 'Все акции у игроков в конце фондового раунда',
        '≥ 1 shares on market at end of SR' => 'В конце фондового раунда на рынке есть хотя бы одна акция',
        'Each share sold' => 'За каждую проданную акцию',
        'Can only change track type at station.' => 'Перейти на другую ширину колеи можно только на станции.',
        'Route must include two non-port stops.' => 'В маршрут должны входить хотя бы две остановки вне портов.',
        'E-Trains cannot use narrow gauge' => 'Электропоезду E нельзя идти по узкой колее.',
        'After corporation finishes operating' => 'После операционного хода этой компании',
        'Company hit max stock value : Game Ends after it operates' =>
          'Курс компании достиг максимума. Партия завершится после её операционного хода.',
        'All but one player is bankrupt' => 'Обанкротились все игроки, кроме одного',
        'Corporation enters end game trigger on stock market' => 'Курс компании достиг биржевой клетки конца партии',
        'The bank runs out of money' => 'В банке закончились деньги',
        'Immediately' => 'Немедленно',
        'Next end of a complete OR set' => 'В конце серии операционных раундов',
      }.freeze

      def self.label(text)
        exact = LABELS[text]
        return exact if exact
        return LABELS[text.split.join(' ')] if text.include?("\n") && text.start_with?('Messina (B14)')

        case text
        when /\A(Issue Bond|Repay Bond) \((L\.\d+)\)\z/
          action, price = Regexp.last_match.captures
          "#{LABELS.fetch(action)} (#{price})"
        when /\ABuy E-Token for (L\.\d+)\z/ then "Купить E-жетон за #{Regexp.last_match(1)}"
        when /\ATake (L\.\d+) loan\z/ then "Взять личный заём #{Regexp.last_match(1)} (штраф L.750 при подсчёте)"
        when /\A(L\.\d+) token fee\z/ then "Плата за жетоны станций: #{Regexp.last_match(1)}"
        when /\A(\d+) is too many hex edges for (.+) train\z/
          "Длина маршрута (#{Regexp.last_match(1)}H) превышает дальность поезда #{Regexp.last_match(2)}."
        when /\A(.+) can issue shares to raise up to (L\.\d+)\.\z/
          "Компания #{Regexp.last_match(1)} может получить до #{Regexp.last_match(2)} от выпуска акций."
        when /\A(.+) cannot redeem bond\z/ then "Компания #{Regexp.last_match(1)} не может погасить облигацию."
        when /\ABank Broken : Game Ends at conclusion of OR (\d+\.\d+)\z/
          "В банке закончились деньги. Партия завершится в конце операционного раунда #{Regexp.last_match(1)}."
        when /\bAFG \(cannot be started now\)/ then text.sub('AFG (cannot be started now)', 'AFG (пока нельзя открыть)')
        end
      end

      def self.description(company)
        text = PRIVATES[company.id]
        return text unless company.id == 'RSA'

        match = company.desc.match(/\APurchasing player takes a president's share \((\d+%)\) of (\S+)\s+and immediately sets its par value\./)
        return text unless match

        "Покупатель получает президентский сертификат #{match[1]} компании #{match[2]} и сразу назначает номинал её акции. #{text}"
      end
    end
  end
end
