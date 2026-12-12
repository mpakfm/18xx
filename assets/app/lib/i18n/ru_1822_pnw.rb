# frozen_string_literal: true

module Lib
  module I18n
    module Ru1822PNW
      SPECIAL_TRAIN = 'Особый поезд нельзя продать другой компании. Он не занимает место в лимите поездов ' \
                      'и не выполняет требование об обязательном наличии поезда. У компании может быть только один ' \
                      'особый поезд. Его доход можно распределить отдельно от дохода остальных поездов: выплатить ' \
                      'полностью, выплатить половину или оставить в кассе. Выплата по любой из двух частей учитывается ' \
                      'для движения курса. Приватка остаётся в игре.'
      LOCAL_TRAIN = "Большая компания или минорка, с фазы 1. Постоянный местный поезд L (LP). #{SPECIAL_TRAIN}"
      PULLMAN = 'Большая компания или минорка, с фазы 3. Прицепите пульмановский вагон к одному из своих поездов. ' \
                'Помимо обычного числа крупных станций этот поезд может учитывать сколько угодно посёлков. ' \
                'Вагон не считается поездом, не занимает место в лимите и не продаётся другим компаниям. ' \
                'У компании может быть один такой вагон. Приватка остаётся в игре.'
      UNTIL_USED = 'После приобретения доход получает компания-владелец. После применения приватка закрывается.'
      REMOVE_TOWN = 'Большая компания или минорка, с фазы 1. Вместо обычной укладки положите жёлтый тайл простого пути ' \
                    'на незастроенный гекс с посёлком либо улучшите тайл посёлка до простого пути следующего цвета. ' \
                    'Гексы с двумя посёлками исключены. Остальные ограничения укладки действуют. ' + UNTIL_USED
      PORT = 'Замените прибрежный тупик без порта тайлом порта. Для маршрутов любой дороги он считается серой внешней ' \
             'зоной. Укладка дополнительная, соединение с сетью владельца не требуется.'

      COMPANIES = {
        'P1' => 'Большая компания, с фазы 5. Даёт обычный поезд 5. Дорога может приобрести приватку в начале хода, ' \
                'даже находясь на лимите поездов. Сразу после приобретения проверьте лимит и сбросьте лишние поезда.',
        'P2' => "Большая компания, с фазы 2. Постоянный поезд 2 (2P). #{SPECIAL_TRAIN}",
        'P3' => LOCAL_TRAIN,
        'P4' => LOCAL_TRAIN,
        'P5' => PULLMAN,
        'P6' => PULLMAN,
        'P7' => REMOVE_TOWN,
        'P8' => REMOVE_TOWN,
        'P9' => 'Большая компания, с фазы 3. Почтовый контракт приносит в кассу половину суммы базовых доходов ' \
                'начальной и конечной станций одного поезда. Удвоения за экспресс или станцию назначения не применяются. ' \
                'Местный поезд L может доставить почту в пределах одного города. Ради большей почтовой выплаты можно ' \
                'закончить маршрут в городе, даже если продолжение через посёлки увеличило бы дивиденд. ' \
                'На один поезд можно назначить только один почтовый контракт.',
        'P10' => 'Большая компания или минорка, с фазы 1. При покупке приватка закрывается, а дорога получает три ' \
                 'строительных кубика из запаса. На шаге укладки пути можно выставить любое число этих кубиков ' \
                 'в дополнение к тайлу, до или после укладки. Кубики можно распределить между несколькими ходами.',
        'P11' => 'Большая компания или минорка, с фазы 3. На шаге строительства можно дополнительно уложить один ' \
                 'жёлтый тайл (большой компании — два) либо один раз улучшить тайл. Можно улучшить тайл, уложенный ' \
                 "обычным действием в этот же ход. Остальные ограничения строительства действуют. #{UNTIL_USED}",
        'P12' => "Большая компания или минорка, с фазы 2. Малый порт. #{PORT} Доход $30 в жёлтой фазе и $40 " \
                 "с зелёной. #{UNTIL_USED}",
        'P13' => "Большая компания, с фазы 3. Большой порт. #{PORT} Доход $40 в зелёной фазе, $50 в коричневой " \
                 "и $60 в серой. #{UNTIL_USED}",
        'P14' => 'Большая компания или минорка, с фазы 3. Для одного поезда бонус за каждый пройденный участок пути ' \
                 'с древесиной увеличивается с $10 до $20. Все требования к соединению для торговли древесиной ' \
                 'сохраняются. После приобретения приватка перестаёт приносить собственный доход.',
        'P15' => 'Большая компания или минорка, с фазы 3. Закройте приватку и поставьте жетон бумажной фабрики ' \
                 'на городской тайл, соединённый путём с соседним лесным гексом. Фабрика добавляет к доходу одного ' \
                 'поезда $10 с фазы 3 и $30 с фазы 5. Бонус совместим с экспрессом E и почтовым контрактом.',
        'P16' => 'Большая компания или минорка, с фазы 2. Вместо обычной укладки проложите один или оба специальных ' \
                 'тайла PNW1 и PNW2 на синих водных гексах. Поезда владельца проходят бесплатно. Каждая другая ' \
                 'дорога вычитает $10 из дохода поезда за каждый пройденный специальный тайл, а банк платит владельцу ' \
                 '$10 за каждый использованный участок. После применения приватка перестаёт приносить собственный доход.',
        'P17' => 'Большая компания или минорка, с фазы 5. Закройте приватку и поставьте жетон лыжной базы на путь ' \
                 'через горный перевал — гекс со значком горы и ценой строительства. Проходящий через него маршрут ' \
                 'получает ещё $30. Бонус не действует для экспресса E.',
        'P18' => 'Большая компания или минорка, с фазы 3. Закройте приватку и улучшите любой жёлтый тайл простого ' \
                 'пути до специального тайла города PNW3 с доходом $30. Обычные ограничения укладки тайлов не действуют.',
        'P19' => 'Большая компания или минорка, с фазы 3. За одну жёлтую укладку положите тайл шахты Rockport ' \
                 '(PNW4) на горный гекс, доступный из сети владельца. Через город на тайле могут ездить только ' \
                 'поезда владельца. Любая дорога может оплатить улучшение или использовать строительные кубики, ' \
                 'чтобы уложить PNW5 с обходным путём. Бонусы других приваток с этой способностью не складываются. ' \
                 'После применения приватка перестаёт приносить собственный доход.',
        'P20' => 'Большая компания или минорка, с фазы 1. Если приватку приобретает минорка без привязки к большой ' \
                 'дороге, выберите связанную минорку, которая ещё не работает и не выставлена на торги. Уберите её ' \
                 'из игры. Ваша минорка занимает её место в паре с большой дорогой. Для образования большой дороги ' \
                 'по-прежнему нужно выполнить условия слияния. Домашняя станция вашей минорки станет домашней ' \
                 'станцией большой дороги.',
        'P21' => 'Большая компания или минорка, с фазы 2. Президент выбирает приватку или минорку из соответствующей ' \
                 'стопки и перемещает её наверх или вниз. Карты, уже выставленные на торги, выбирать нельзя. ' \
                 'Президент большой дороги вместо этого может перевести один обменный жетон станции в доступные ' \
                 'для установки. После применения приватка закрывается.',
      }.freeze

      SETUP_LABELS = {
        'Starting Packet Variant' => 'Стартовые наборы',
        'Quick start setup for players new to 1822/1822PNW to jump right into operating round action.' =>
          'Готовые стартовые наборы для знакомства с 1822 и 1822PNW. Игра сразу переходит к операционному раунду.',
        'Remove two L/2 trains' => 'Убрать два поезда L/2',
        'Remove three L/2 trains' => 'Убрать три поезда L/2',
        'Short Scenario' => 'Короткий сценарий',
        'Southern Regional Scenario' => 'Южный региональный сценарий',
        '(2-3 players) shorter game using only companies on the southern part of the map' =>
          'Сокращённая партия для 2–3 игроков с компаниями южной части карты.',
        'Cannot use L/2 Train Roster Adjustment with the Starting Packet Variant' =>
          'Стартовые наборы несовместимы с сокращением числа поездов L/2.',
        'Cannot use both L/2 Train Roster Adjustment Variants' => 'Выберите один вариант сокращения числа поездов L/2.',
      }.freeze

      LABELS = {
        'MINOR RAILWAY' => 'МИНОРКА',
        'REGIONAL RAILWAY' => 'РЕГИОНАЛЬНАЯ ДОРОГА',
        'EMPTY BIDBOX' => 'ПУСТОЕ МЕСТО НА ТОРГАХ',
        'Bid or buy/sell shares' => 'Сделать ставку или купить/продать акции',
        'Pass (Bids)' => 'Пас на торгах',
        'Convert from minor' => 'Преобразовать минорку',
        'Only the owner of the associated minor can convert' => 'Преобразовать связанную минорку может только её владелец.',
        'Exchange options' => 'Условия обмена',
        'Merge Corporation' => 'Объединить компании',
        'How to pay' => 'Способ оплаты минорки',
        'What to do with the token' => 'Выберите действие с жетоном станции',
        'Replace token on the map with an exchange token' => 'Заменить жетон на карте обменным жетоном',
        'Move an exchange token to available token area on the corporation chart' => 'Перевести обменный жетон в доступные',
        'Remove the minors token since no exchange tokens is available' => 'Снять жетон минорки: обменных жетонов не осталось',
        'Places destination token in its first OR' => 'Ставит жетон назначения в свой первый операционный раунд',
        'Acquire a minor' => 'Поглотить минорку',
        'Skip (Minor acquisition)' => 'Пропустить поглощение минорки',
        'Pick which associated minor to replace' => 'Выберите связанную минорку для замены',
        'Place the Destination Token' => 'Поставить жетон станции назначения',
        'Skip (Destination Token)' => 'Пропустить установку жетона назначения',
        'Reminder: unacquired private companies count against your certificate limit.' =>
          'Приватки, которые остались у вас на руках, учитываются в лимите сертификатов.',
        'Attach pullman (P+) to a train' => 'Прицепить пульмановский вагон (P+) к поезду',
        'Half Pay' => 'Выплатить половину',
        'Pay out' => 'Выплатить полностью',
        'Acquire a minor from bidbox' => 'Поглощение минорки с торгов',
        'Can acquire a minor from bidbox for $200, must have connection to start location' =>
          'Можно выкупить выставленную на торги минорку за $200 при наличии соединения с её домашним гексом.',
        'Minors receive $100 in capital' => 'Стартовый капитал минорки — $100',
        'Minors receive $100 capital with 50 stock value' => 'В кассу минорки поступает $100. Начальный курс акции — $50.',
        'Minors receive 2X stock value in capital' => 'В кассу минорки поступает удвоенный начальный курс',
        'Minors receive 2X stock value as capital and float at between 50 to 100 stock value based on bid' =>
          'Ставка определяет начальный курс в пределах $50–100. Минорка получает в кассу двойную сумму курса.',
        'Minors receive winning bid as capital' => 'Вся выигравшая ставка поступает в кассу минорки',
        'Minors receive entire winning bid as capital and float at between 50 to 100 stock value based on bid' =>
          'В кассу минорки поступает вся выигравшая ставка. Она определяет начальный курс в пределах $50–100.',
        'Buy trains' => 'Покупка поездов',
        'Can buy trains from other corporations' => 'Разрешена покупка поездов у других дорог.',
        'Majors 50% float' => 'Запуск большой дороги при 50%',
        'Majors companies require 50% sold to float' => 'Большая дорога начинает работу после продажи 50% акций.',
        'Full capitalisation' => 'Полная капитализация',
        'Major companies receive full capitalisation when floated' => 'При запуске большая дорога получает полный капитал.',
        'Majors receives full capitalisation (the remaining five shares are placed in the bank)' =>
          'Большая дорога получает полный капитал. Оставшиеся пять акций переходят в банк.',
        'Par (Majors and Minors, Phases 2-7)' => 'Номинал больших дорог и минорок в фазах 2–7',
        'Par (Minors only. Phases 1-7)' => 'Номинал только для минорок в фазах 1–7',
        'Dividend 0 or withheld' => 'Нулевой дивиденд или вся выручка оставлена в кассе',
        'Dividend < share price' => 'Дивиденд меньше курса акции',
        'Dividend ≥ share price, < 2x share price' => 'Дивиденд от одного курса акции до двух, не включая два',
        'Dividend ≥ 2x share price' => 'Дивиденд не меньше двойного курса',
        'Dividend ≥ 3x share price, share price <= 150' => 'Дивиденд не меньше тройного курса при курсе до $150 включительно',
        'Minor company dividend > 0' => 'Минорка выплатила дивиденд',
        'Each share sold (if sold by director)' => 'За каждую акцию, проданную президентом',
        'One or more shares sold (if sold by non-director)' => 'За продажу любого числа акций другим игроком',
        'Corporation sold out at end of SR' => 'Все акции у игроков в конце фондового раунда',
        'When a train runs between its home station token and its destination station token it doubles ' \
        'the value of its destination station. This only applies to one train per operating turn.' =>
          'Один поезд за ход компании может удвоить доход станции назначения, соединив её с домашней станцией.',
        'Mail contract(s) gives a subsidy equal to one half of the base value of the start and end ' \
        'stations from one of the trains operated. Doubled values (for E trains or destination tokens) ' \
        'do not count. L-trains can use mail contracts, even if they visit one city and no towns.' =>
          'За почтовый контракт дорога получает половину суммы базовых доходов первой и последней станций поезда. ' \
          'Удвоения за экспресс E и станцию назначения не применяются. Поезд L может доставить почту в одном городе.',
      }.freeze

      PREFIXES = {
        'Float Order: ' => 'Очерёдность запуска: ',
        'Share Price: ' => 'Курс акции: ',
        'Starting Cash: ' => 'Стартовая касса: ',
        'Minor Associations: ' => 'Связи минорок с большими дорогами: ',
        'Minors: ' => 'Минорки: ',
        'Privates: ' => 'Приватки: ',
        'Bid box ' => 'Место на торгах №',
        'Acquisition value ' => 'Стоимость поглощения ',
        'Market value ' => 'Рыночная стоимость ',
        'Exchange tokens: ' => 'Обменные жетоны: ',
        'Associated minor for ' => 'Минорка, связанная с ',
        'Home: ' => 'Домашняя станция: ',
        'Destination: ' => 'Станция назначения: ',
        'Corporations that can merge with ' => 'Возможные партнёры по слиянию для ',
        'Minors that can merge with ' => 'Доступные для поглощения минорки для ',
      }.freeze

      ROUTE_BONUSES = {
        'Mill' => 'бумажная фабрика',
        'LB' => 'лесопромышленник',
        'Ski Haus' => 'лыжная база',
        'Portage' => 'плата за переправу',
      }.freeze

      def self.label(text)
        SETUP_LABELS[text.strip] || play_label(text)
      end

      def self.play_label(text)
        exact = LABELS[text.strip]
        return exact if exact

        PREFIXES.each do |english, russian|
          return russian + text.delete_prefix(english) if text.start_with?(english)
        end

        case text
        when /\A(\d+)% to float\z/ then "Для запуска осталось #{Regexp.last_match(1)}%"
        when / \([+-]\$?\d+ (?:Mill|LB|Ski Haus|Portage)\)/
          text.gsub(/(\([+-]\$?\d+ )(Mill|LB|Ski Haus|Portage)\)/) do
            "#{Regexp.last_match(1)}#{ROUTE_BONUSES.fetch(Regexp.last_match(2))})"
          end
        when /\AChoose par value for new company \(total value of minors is (.+)\)\z/
          "Выберите номинал новой дороги (суммарная стоимость минорок — #{Regexp.last_match(1)})"
        when /\AChoose number of shares to make up minors value of (.+)\z/
          "Выберите количество акций при обмене минорок стоимостью #{Regexp.last_match(1)}"
        when /\A(.+) receives (\d+) shares(?: and (pays )?([£$][\d,]+))?\z/
          owner, count, pays, amount = Regexp.last_match.captures
          value = "#{owner} получает акции (#{count})"
          amount ? "#{value} и #{pays ? 'доплачивает' : 'получает'} #{amount}" : value
        when /\AReplace (.+) as associated minor for (.+)\z/
          "Заменить минорку #{Regexp.last_match(1)}, связанную с #{Regexp.last_match(2)}"
        when /\A(.+) moves a token from exchange to available\z/
          "#{Regexp.last_match(1)} переводит обменный жетон в доступные"
        when /\A(.+)-(Top|Bottom)\z/
          name, position = Regexp.last_match.captures
          "#{name} — #{position == 'Top' ? 'наверх' : 'вниз'} стопки"
        when /\AChoose (.+)'s dividend \((.+)\) if this is to be different from the other trains\z/
          "Выберите отдельную выплату для поезда #{Regexp.last_match(1)} с доходом #{Regexp.last_match(2)}"
        when /\A(.+) pays ([£$][\d,]+) to the bank\z/
          "#{Regexp.last_match(1)} платит банку #{Regexp.last_match(2)}"
        when /\AReceive ([£$][\d,]+) from (.+)\z/
          "Получить #{Regexp.last_match(1)} от #{Regexp.last_match(2)}"
        when /\AReceive ([12]) shares?( and pay | and )?([£$][\d,]+)? (?:from|to) (.+)\z/
          count, operation, cash, corp = Regexp.last_match.captures
          shares = count == '1' ? 'одну акцию' : 'две акции'
          return "Получить #{shares} от #{corp}" unless cash
          return "Получить #{shares} и доплатить #{cash} компании #{corp}" if operation == ' and pay '

          "Получить #{shares} и #{cash} от #{corp}"
        when /\Ano bids: will remove two L\/2 trains\z/ then 'Без ставок из депо уберут два поезда L/2'
        when /\Ano bids: will remove L\/2 train and 3 train\z/ then 'Без ставок из депо уберут L/2 и поезд 3'
        when /\Ano bids: will remove (.+) train\z/ then "Без ставок из депо уберут поезд #{Regexp.last_match(1)}"
        when /\A([\w+\/]+) train\z/ then "Поезд #{Regexp.last_match(1)}"
        when /\AL \(local\) trains run in a city which has a (.+?) token\. They can additionally .+each station token\.\z/
          "Поезд L может проехать в городе с жетоном #{Regexp.last_match(1)} и по желанию добавить один посёлок. " \
            'На каждом жетоне станции может работать только один поезд L.'
        end
      end

      POWER_NAMES = {
        '5-Train' => 'поезд 5', 'Permanent 2T' => 'постоянная двойка', 'Permanent LT' => 'постоянный местный поезд',
        'Pullman' => 'пульмановский вагон', 'Remove Town' => 'убрать посёлок', 'Mail Contract' => 'почтовый контракт',
        'Three Builder Cubes' => 'три строительных кубика', 'Extra Tile Lay' => 'дополнительная укладка',
        'Small Port' => 'малый порт', 'Large Port' => 'большой порт', '2x Timber Value' => 'двойной доход от древесины',
        'City Revenue' => 'доход города', 'Special Tile Placement' => 'особая укладка', 'Route Enhancement' => 'бонус маршрута',
        'Special Tile Upgrade' => 'особое улучшение', 'Minor Status Upgrade' => 'смена привязки минорки',
        'Move Card/Exchange Token' => 'перемещение карты или обменного жетона',
      }.freeze

      def self.company_name(company)
        case company.name
        when /\A(P\d+)-(.+) \(([^()]+)\)\z/
          id, name, power = Regexp.last_match.captures
          "#{id} — #{name} (#{POWER_NAMES.fetch(power, power)})"
        when /\AMINOR: (.+)\z/ then "Минорка #{Regexp.last_match(1)}"
        when /\AREGIONAL: (.+)\z/ then "Региональная дорога #{Regexp.last_match(1)}"
        else LABELS.fetch(company.name, company.name)
        end
      end

      def self.description(company)
        return COMPANIES[company.id] if COMPANIES.key?(company.id)

        case company.desc
        when /\AA 50% director’s certificate in this company\. (?:Associated with the (.+?)\. )?Starting location is (.+)\.\z/
          association, location = Regexp.last_match.captures
          site, linked = location.split('. M9 is purchased along with M7 for a minimum bid of ', 2)
          text = 'Сертификат президента минорки, 50%.'
          text += " Связана с #{association}." if association
          text += " Домашняя станция — #{site}."
          linked ? "#{text} M7 и M9 приобретаются вместе. Минимальная ставка — #{linked}." : text
        when /\AOwnership certificate in the (.+?)\. Starting location is (.+)\.\z/
          railway, location = Regexp.last_match.captures
          "Сертификат владельца региональной дороги #{railway}. Домашняя станция — #{location}."
        else
          company.desc
        end
      end
    end
  end
end
