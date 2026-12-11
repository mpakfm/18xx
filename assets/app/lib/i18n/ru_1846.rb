# frozen_string_literal: true

module Lib
  module I18n
    module Ru1846
      NAMES = {
        'MS' => 'Michigan Southern (независимая дорога)',
        'BIG4' => 'Big 4 (независимая дорога)',
        'MAIL' => 'Почтовый контракт',
        'TBC' => 'Тоннельно-взрывная компания (TBC)',
        'MPC' => 'Мясокомбинат (MPC)',
        'SC' => 'Пароходная компания (SC)',
      }.freeze

      PRIVATES = {
        'MS' => 'Начинает с $60, поездом 2 и станцией в Detroit (C15). Ходит первой и может провести поезд уже в первом ОР. ' \
                'Половину выручки получает владелец, половину — сама дорога. Покупатель получает кассу, поезд и станцию MS. ' \
                'Если MS уже ходила в этом ОР, покупатель сможет провести её поезд со следующего ОР.',
        'BIG4' => 'Начинает с $40, поездом 2 и станцией в Indianapolis (G9). Ходит после MS, до крупных компаний, ' \
                  'и может провести поезд уже в первом ОР. Половину выручки получает владелец, половину — сама дорога. ' \
                  'Покупатель получает кассу, поезд и станцию Big 4. Если Big 4 уже ходила в этом ОР, ' \
                  'покупатель сможет провести её поезд со следующего ОР.',
        'C&WI' => 'Резервирует место для станции на юго-восточном въезде в Chicago (D6), со стороны E7. ' \
                  'Компания-покупатель может бесплатно поставить туда дополнительный жетон станции даже без связи со своей сетью. ' \
                  'Резерв снимается при продаже приватки компании или при её закрытии.',
        'MAIL' => 'Компания получает по $10 за каждую остановку, которую посетил один её поезд. Для подсчёта берётся маршрут ' \
                  'с наибольшим числом посещённых остановок, включая те, которые поезд N/M пропускает при расчёте обычной выручки. ' \
                  'У компании контракт действует до конца партии. У игрока он закрывается в начале фазы III.',
        'TBC' => 'Компания-владелец платит на $20 меньше за укладку в горах (коричневый треугольник) ' \
                 'и за соединение через тоннель (коричневая граница гекса). Строительство мостов оплачивается полностью.',
        'MPC' => 'После покупки приватки компания назначает бонус +$30 одному городу на выбор — St. Louis (I1) или Chicago (D6). ' \
                 'Бонус к выручке её маршрутов действует и после закрытия приватки в фазе III. В начале фазы IV жетон снимается.',
        'SC' => 'Игрок-владелец выбирает порт и дорогу, которая получит бонус за рейс в этот порт. Подходит и независимая дорога. ' \
                'Wheeling (G19) и Holland (B8) дают по $40, Chicago Connections (C5), Toledo (D14) и St. Louis (I1) — по $20. ' \
                'В начале каждого ОР игрок может сменить порт, дорогу или оба назначения. После покупки приватки компанией ' \
                'бонус закрепляется за покупателем, а порт по-прежнему можно менять. У игрока бонус снимается в начале фазы III, ' \
                'у компании сохраняется до начала фазы IV.',
        'LSL' => 'Компания может бесплатно улучшить Cleveland (E17) или Toledo (D14) до зелёного тайла. ' \
                 'Это одно дополнительное улучшение.',
        'MC' => 'Компания может дополнительно уложить до двух бесплатных жёлтых тайлов в B10 и B12. Если кладёт оба, ' \
                'их пути должны соединяться. Связь со своей сетью не требуется.',
        'O&I' => 'Компания может дополнительно уложить до двух бесплатных жёлтых тайлов в F14 и F16. Если кладёт оба, ' \
                 'их пути должны соединяться. Связь со своей сетью не требуется.',
        'BT' => 'После покупки приватки компания ставит в Cincinnati (H12) жетон +$20 к выручке своих маршрутов. ' \
                'Бонус действует и после закрытия приватки в фазе III. В начале фазы IV жетон снимается.',
        'LM' => 'Если Cincinnati (H12) и Dayton (G13) ещё не соединены, компания может проложить между ними путь ' \
                'без связи со своей сетью. Для этого можно дополнительно уложить или улучшить по одному тайлу в каждом гексе. ' \
                'Сами тайлы бесплатны. Если новый путь завершает мост в Cincinnati, за мост нужно заплатить $40.',
      }.freeze

      BONUSES = {
        'Port' => 'порт',
        'Meat-Packing' => 'мясокомбинат',
        'Boomtown' => 'Boomtown (+$20)',
        'E/W' => 'восток–запад',
        'Mail Contract' => 'почтовый контракт',
      }.freeze

      LABELS = {
        '1st Edition Private Companies' => 'Приватки первого издания',
        'Exclude the 2nd Edition companies Boomtown and Little Miami' => 'Убрать из партии Boomtown и Little Miami.',
        'Guarantee 2E and C&O' => 'Обязательно включить Boomtown, Little Miami и C&O',
        'Ensure that Boomtown, Little Miami, and Chesapeake & Ohio Railroad are not removed during setup.' =>
          'При подготовке оставить в игре обе приватки второго издания и компанию Chesapeake & Ohio Railroad.',
        'Cannot guarantee 2nd Edition companies if using 1st Edition' => 'Выберите один из двух вариантов состава приваток.',
        '2p Variant' => 'Вариант для двоих',
        'unofficial rules for two players' => 'неофициальные правила для двух игроков',
        'Draft Round' => 'Драфт приваток',
        'Draft Companies' => 'Выбор карты на драфте',
        'Pass (Buy)' => 'Отказаться от покупки (цена снизится на $10)',
        'Assign Steamboat Company' => 'Выбор порта и дороги для пароходной компании',
        'Skip Assign' => 'Пропустить назначение',
        'Buy/Use Companies' => 'Купить приватку или применить её способность',
        'Cannot buy minor because train tight' => 'Для покупки независимой дороги нужно место в лимите поездов.',
        'President may not sell shares while corporation can issues shares.' =>
          'Президент может продать свои акции, только когда компания исчерпает возможность выпуска акций.',
        'Issue or Redeem Shares' => 'Выпуск или выкуп акций',
        'Skip (Issue/Redeem)' => 'Пропустить выпуск и выкуп акций',
        'Receives an initial subsidy of 1x par value' => 'При запуске получает субсидию в один номинал акции',
        'When floated IC receives a one-time subsidy equal to its par price into its treasury.' =>
          'При запуске IC один раз получает в кассу сумму, равную номиналу её акции.',
        'Free yellow tile lays on "IC" hexes' => 'Бесплатная укладка жёлтых тайлов в гексах IC',
        'IC lays yellow tiles for free on hexes marked with an IC icon (E5, F6, G5, H6 and J4).' =>
          'IC бесплатно укладывает жёлтые тайлы в гексах со своим значком (E5, F6, G5, H6 и J4).',
        'Reserved $40 token in Erie (D20)' => 'Резерв места в Erie (D20), станция за $40',
        '$40 token in Erie (D20)' => 'Станция в Erie (D20) за $40',
        'Reserved $40 Centralia (I5) token' => 'Резерв места в Centralia (I5), станция за $40',
        '$40 Centralia (I5) token' => 'Станция в Centralia (I5) за $40',
        'Remove Bonuses' => 'Снятие бонусов',
        'Remove Steamboat, Meat Packing, and Boomtown bonuses' => 'Снять бонусы пароходной компании, мясокомбината и Boomtown.',
        'Remove Reservations' => 'Снятие резерва станций',
        'Remove reserved token slots for corporations' => 'Освободить места под станции, зарезервированные за компаниями.',
        'Companies Close' => 'Закрытие приваток',
        'All companies unless otherwise noted are discarded from the game' => 'Закрыть все приватки, кроме указанных исключений.',
        'Can Buy Companies' => 'Покупка приваток',
        'All corporations can buy companies from players' => 'Компании могут покупать приватки у игроков.',
        'Dividend < 1/2 stock price' => 'Дивиденд меньше половины курса акции',
        'Dividend ≥ 1/2 stock price but < stock price' => 'Дивиденд не меньше половины курса акции, но меньше полного курса',
        'Dividend ≥ stock price' => 'Дивиденд не меньше курса акции',
        'Dividend ≥ 2X stock price' => 'Дивиденд не меньше двойного курса акции',
        'Dividend ≥ 3X stock price and stock price ≥ 165' => 'Дивиденд не меньше тройного курса акции при курсе от $165',
        'Corporation director sells any number of shares' => 'Президент продаёт одну или несколько акций компании',
        'Corporation has any shares in the Market at end of an SR' => 'В конце фондового раунда на рынке есть акции компании',
        'Corporation is sold out at end of an SR' => 'В конце фондового раунда все акции компании у игроков',
        'In order for an N/M train to earn bonuses for an East to West route, both of the East to West locations ' \
        'must be counted among the N locations.' =>
          'Чтобы получить бонус за маршрут «восток–запад», включите в N оплачиваемых остановок и восточный, и западный пункт.',
        'Cannot lay and upgrade a tile in the same hex with Little Miami' =>
          'Little Miami может выполнить в каждом гексе только одно действие — укладку или улучшение.',
        'All but one player is bankrupt' => 'Обанкротились все игроки, кроме одного',
        'Par value' => 'Стартовый номинал акции',
        'Corporation closes' => 'Компания закрывается',
        'The bank runs out of money' => 'В банке закончились деньги',
        'Immediately' => 'Немедленно',
        'Next end of a complete OR set' => 'В конце серии операционных раундов',
      }.freeze

      def self.company_name(company)
        return "Пас (#{Regexp.last_match(1)})" if company.id =~ /\APass \((\d+)\)\z/

        NAMES.fetch(company.id, company.name)
      end

      def self.description(company)
        return 'Возьмите эту карту, чтобы пропустить покупку приватки на этом ходу драфта.' if company.id.match?(/\APass \(\d+\)\z/)

        PRIVATES[company.id]
      end

      def self.label(text)
        exact = LABELS[text]
        return exact if exact

        case text
        when /\A\(?[A-Z]+\d+\)?(?:-\(?[A-Z]+\d+\)?)* \+ /
          path, *bonuses = text.split(' + ')
          ([path] + bonuses.map { |bonus| BONUSES.fetch(bonus, bonus) }).join(' + ')
        when /\A(.+) may assign Steamboat Company to a new (hex|corporation or minor|hex and\/or corporation or minor)\.\z/
          owner, target = Regexp.last_match.captures
          choice = { 'hex' => 'другой порт', 'corporation or minor' => 'другую дорогу (включая независимую)',
                     'hex and/or corporation or minor' => 'другой порт, другую дорогу (включая независимую) или оба сразу' }
          "#{owner} может выбрать #{choice.fetch(target)} для пароходной компании."
        when /\A\s*Currently assigned to (.+)\.\z/
          "Текущее назначение — #{Regexp.last_match(1).sub(/\A([A-Z]+\d+) and /, '\\1 и ')}."
        when /\AN\/M trains \((.+)\) may visit M locations, but only earn revenue from the best combination of N locations\.\z/
          "Поезда N/M (#{Regexp.last_match(1)}) могут посетить M остановок. Доход дают N остановок с наибольшей суммарной выручкой."
        when /\AOne of the N locations must include a (.+) token\.\z/
          "Хотя бы на одной из N оплачиваемых остановок должна стоять станция #{Regexp.last_match(1)}."
        when /\A(Reserved )?(\$\d+) token\/(\$\d+) teleport on (\w+)\z/
          reserved, connected, remote, hex = Regexp.last_match.captures
          "#{reserved ? 'Резерв места' : 'Станция'} в #{hex}. Со связью — #{connected}, без связи — #{remote}"
        when /\AMay place token in (.+) for (\$\d+) if connected, (\$\d+) otherwise\. This token slot is reserved until Phase IV\.\z/
          city, connected, remote = Regexp.last_match.captures
          city = 'Fort Wayne (E11)' if city == 'Ft. Wayne (E11)'
          "Станция в #{city} стоит #{connected} при соединении со своей сетью или #{remote} без него. Место зарезервировано до фазы IV."
        when /\AMay place (\$\d+) token in (.+) if connected\. This token slot is reserved until Phase IV\.\z/
          price, city = Regexp.last_match.captures
          "При соединении со своей сетью компания может поставить станцию в #{city} за #{price}. Место зарезервировано до фазы IV."
        when /\A(\w+) and (\w+) are already connected, cannot use Little Miami\z/
          "Гексы #{Regexp.last_match(1)} и #{Regexp.last_match(2)} уже соединены. Применить Little Miami нельзя."
        when /\A(\w+) and (\w+) must be connected after using Little Miami\z/
          "После укладки пути Little Miami гексы #{Regexp.last_match(1)} и #{Regexp.last_match(2)} должны соединяться."
        when /\ASome new track on each tile laid by Little Miami must be used to connect (\w+) and (\w+)\z/
          "Путь между #{Regexp.last_match(1)} и #{Regexp.last_match(2)} должен проходить по новому участку каждого тайла Little Miami."
        when /\ABank Broken : Game Ends at conclusion of OR (\d+\.\d+)\z/
          "В банке закончились деньги. Партия завершится в конце операционного раунда #{Regexp.last_match(1)}."
        end
      end
    end
  end
end
