# frozen_string_literal: true

module Lib
  module I18n
    module Ru1862
      LABELS = {
        '8 tokens' => '8 жетонов станций',
        'Allow a maximum of 8 station markers per company instead of 7' => 'У каждой компании может быть до 8 жетонов станций вместо 7.',
        'Short Length' => 'Короткая партия',
        'Use reduced train numbers in train roster' => 'В депо меньше поездов.',
        'Long Length' => 'Длинная партия',
        'Use increased train numbers in train roster' => 'В депо больше поездов.',
        'Solo' => 'Соло',
        'Solo variant' => 'Вариант для одного игрока',
        'Parliament Round' => 'Парламентский раунд',
        'Select and Bid on Charter' => 'Выберите компанию и предложите ставку за парламентскую привилегию',
        'Bid on Selected Charter' => 'Торги за парламентскую привилегию',
        'Par Company' => 'Назначьте номинал акции',
        'Buy Additional Shares' => 'Покупка дополнительных акций',
        'Chartered' => 'С парламентской привилегией',
        'Cannot start' => 'Компания пока недоступна для открытия',
        'Receivership' => 'Под внешним управлением',
        'Forced Sale of Assets' => 'Вынужденная продажа активов',
        'Buy Tokens' => 'Покупка жетонов станций',
        'Number of Tokens to Buy' => 'Сколько жетонов станций купить',
        'Upgrade home hex' => 'Улучшите тайл домашней станции',
        'Add Token/Rail Link' => 'Поставьте станцию или установите связь с London',
        'Add Token' => 'Установите жетон станции',
        'Choose Survivor' => 'Выбор компании, которая продолжит работу',
        'Select Corporation to Survive' => 'Какая компания продолжит работу',
        'Choose token to remove' => 'Выберите жетон станции для снятия',
        'Option share choice' => 'Решение по опционной акции',
        'Sell or Buy option (partial) share' => 'Продать или выкупить опционную акцию',
        'Sell or Buy option (partial) share on behalf of surviving company' =>
          'Продать или выкупить опционную акцию от имени компании, которая продолжает работу',
        'Sell or Buy option (partial) share - may allow retaining presidency' =>
          'Продать или выкупить опционную акцию. Выкуп может позволить вам сохранить президентство.',
        'Redeem a Share' => 'Выкуп собственной акции',
        'Skip (Redeem)' => 'Пропустить выкуп акции',
        'Sell Stock for Forced Purchase' => 'Продать акции для обязательной покупки поезда',
        'Refinance for Forced Purchase' => 'Рефинансировать компанию для обязательной покупки поезда',
        'Enter Bankruptcy (Forced Purchase)' => 'Объявить компанию банкротом при обязательной покупке поезда',
        'Additional Warranties (each)' => 'Цена одной дополнительной гарантии',
        'Warranties (each)' => 'Цена одной гарантии',
        'G Hudson Manoeuvre' => 'Манёвр Джорджа Хадсона',
        'Must be connected to London to place rail link' => 'Для установки жетона связи нужен путь до London.',
        'Cannot build rail link after laying track' => 'Жетон связи с London нужно поставить до укладки пути.',
        'Token/rail link already placed this turn' => 'В этот ход компания уже поставила жетон станции или связи с London.',
        'Already built rail link to London' => 'У компании уже есть связь с London.',
        'Token is already used' => 'Этот жетон уже использован.',
        "Cannot lay an 'N' tile now" => 'Сейчас нельзя уложить тайл N.',
        'tile already laid' => 'Этот тайл уже уложен.',
        'At least one route must include home token' => 'Хотя бы один маршрут должен проходить через жетон домашней станции.',
        'Routes must intersect with each other' => 'Маршруты компании должны образовывать связную сеть.',
        'All non-permanent freight trains need to connect end-to-end' =>
          'Маршруты всех устаревающих грузовых поездов должны соединяться конечными пунктами.',
        'Non-permanent freight trains must connect to permanent trains' =>
          'Маршруты устаревающих грузовых поездов должны соединяться с маршрутами постоянных.',
        'Train cannot visit London w/o link' => 'Чтобы включить London в маршрут, компании нужен жетон связи с городом.',
        'Route cannot begin/end in a town' => 'Маршрут нельзя начинать или заканчивать в посёлке.',
        'Local train cannot visit an offboard' => 'Местный поезд не может заходить за край карты.',
        'Route cannot visit two red offboards or two ports' => 'Один маршрут не может включать два красных выхода за край карты или два порта.',
        'Par values for chartered corporations' => 'Номиналы компаний с парламентской привилегией',
        'Par values for unchartered corporations' => 'Номиналы компаний без парламентской привилегии',
        'Corporation bankrupts' => 'Компания объявляется банкротом',
        'End game trigger' => 'Начало отсчёта до конца партии',
        'Ignore first share sold when moving price (except president)' =>
          'При продаже акций первая акция не снижает курс. Если продаёт президент, учитываются все акции.',
        'Ignore first 2 shares sold when moving price (except president)' =>
          'При продаже акций первые две акции не снижают курс. Если продаёт президент, учитываются все акции.',
        'Dividend 0 or withheld' => 'Нулевой дивиденд или вся выручка оставлена в кассе',
        'Dividend < share price' => 'Дивиденд меньше курса акции',
        'Dividend ≥ share price' => 'Дивиденд не меньше курса акции',
        'Dividend ≥ 2x share price' => 'Дивиденд не меньше двойного курса',
        'Dividend ≥ 3x share price' => 'Дивиденд не меньше тройного курса',
        'Dividend ≥ 4x share price' => 'Дивиденд не меньше четырёхкратного курса',
        'Per share sold' => 'За каждую проданную акцию',
        '1 ↙ or ↖ (zigzag movement)' => '1 ↙ или ↖ (зигзагом)',
        'Sold out at end of SR' => 'Все акции у игроков в конце фондового раунда',
        'Price Change' => 'Изменение курса',
        '3 per kind' => 'До 3 поездов каждого типа',
        'Limit of 3 trains of each kind (Freight/Local/Express)' => 'До 3 грузовых, 3 местных и 3 экспрессов.',
        '2 per kind' => 'До 2 поездов каждого типа',
        'Limit of 2 trains of each kind (Freight/Local/Express)' => 'До 2 грузовых, 2 местных и 2 экспрессов.',
        '3 total' => 'До 3 поездов всего',
        'Limit of 3 trains total' => 'У компании может быть до 3 поездов в сумме.',
        'First offboard' => 'Первое значение дохода',
        'First offboard/port value used for revenue' => 'Для портов и выходов за край карты берите первое значение дохода.',
        'Middle offboard' => 'Среднее значение дохода',
        'Middle offboard/port value used for revenue' => 'Для портов и выходов за край карты берите среднее значение дохода.',
        'Last offboard' => 'Последнее значение дохода',
        'Last offboard/port value used for revenue' => 'Для портов и выходов за край карты берите последнее значение дохода.',
        'Bank Broken' => 'В банке закончились деньги',
        'Company hit max stock value' => 'Курс компании достиг максимума',
        'LNER Trigger' => 'Образование LNER',
        'LNER will form at end of OR set, game ends at end of following OR set' =>
          'LNER образуется в конце текущей серии операционных раундов. Партия завершится в конце следующей серии.',
        'The bank runs out of money before LNER forms' => 'В банке закончились деньги до образования LNER',
        'LNER forms before bank runs out of money' => 'LNER образовалась до того, как в банке закончились деньги',
        'Corporation enters end game trigger on stock market' => 'Курс компании достиг биржевой клетки конца партии',
        'Next end of an OR' => 'В конце ближайшего операционного раунда',
        'Next end of a complete OR set' => 'В конце серии операционных раундов',
      }.freeze

      PERMITS = { 'freight' => 'грузовые', 'local' => 'местные', 'express' => 'экспрессы' }.freeze

      def self.label(text)
        exact = LABELS[text]
        return exact if exact

        case text
        when /\A(Bank Broken|Company hit max stock value|) : Game Ends at conclusion of (?:this OR \(|the next OR \(|OR )(\d+\.\d+)\)?\z/
          reason, round = Regexp.last_match.captures
          cause = reason.empty? ? 'Образована LNER' : LABELS.fetch(reason)
          "#{cause}. Партия завершится в конце операционного раунда #{round}."
        when /\APermits: (.*)\z/
          types = Regexp.last_match(1).split(',').map { |type| PERMITS.fetch(type, type) }
          "Разрешения на поезда: #{types.join(', ')}"
        when /\APar: (.+)\z/ then "Номинал: #{Regexp.last_match(1)}"
        when /\APhase available: (.+)\z/ then "Доступна с фазы #{Regexp.last_match(1)}"
        when /\ACorporations that can merge with (.+)\z/ then "Партнёры для слияния с #{Regexp.last_match(1)}"
        when /\AReminder: You are still under obligation for (\d+) Chartered Compan(?:y|ies)\.\z/
          "До конца фондового раунда нужно запустить компании с парламентской привилегией. Осталось: #{Regexp.last_match(1)}."
        when /\A(Sell|Redeem \(buy\)) (.+?) (?:(\d+%) )?option share (\(Director's certificate\) )?for (£[\d,]+)\z/
          action, corp, percent, director, price = Regexp.last_match.captures
          share = director ? 'опцион на сертификат президента' : "опционную акцию #{percent}"
          "#{action == 'Sell' ? 'Продать' : 'Выкупить'} #{share} #{corp} за #{price}"
        when /\A(.+) is in receivership \(it has no president\)\. Most of its actions are automated, but the majority share owner \((.+)\) must manually run its trains\. Please enter the best route you see for .+\.\z/
          corp, player = Regexp.last_match.captures
          "#{corp} под внешним управлением. Большинство действий выполняется автоматически. " \
            "Крупнейший акционер (#{player}) должен выбрать самые доходные маршруты для её поездов."
        when /\AMaximum bid for (.+) is (.+)\z/
          "Максимальная ставка для #{Regexp.last_match(1)} — #{Regexp.last_match(2)}."
        when /\ABid must be a multiple of (\d+)\z/ then "Ставка должна быть кратна £#{Regexp.last_match(1)}."
        when /\AMust lay home track tile for (.+)\z/ then "Сначала уложите домашний тайл #{Regexp.last_match(1)}."
        when /\ACannot remove (.+) token\z/ then "Нельзя снять жетон #{Regexp.last_match(1)}."
        when /\A(.+) cannot afford warranty cost of (.+) in addition to train\z/
          "У #{Regexp.last_match(1)} недостаточно денег, чтобы вместе с поездом оплатить гарантии на #{Regexp.last_match(2)}."
        when /\ACan only purchase (\d+) warranties for train\z/
          "Максимальное число гарантий для этого поезда — #{Regexp.last_match(1)}."
        when /\ARoute cannot reuse track on (.+)\z/ then "Маршрут дважды проходит по одному пути на гексе #{Regexp.last_match(1)}."
        when /\A(\d+) is too many hexes for a (.+) train\z/
          "Маршрут длиной #{Regexp.last_match(1)} гексов превышает дальность поезда #{Regexp.last_match(2)}."
        end
      end

      def self.company_name(company)
        company.name.sub(/\A(.+) Obligation\z/) { "Обязательство по #{Regexp.last_match(1)}" }
      end

      def self.description(company)
        if (match = /\ACertificate for (\d+%) of (.+?)\.\z/.match(company.desc.to_s))
          return "Сертификат на #{match[1]} акций #{match[2]}."
        end

        company.desc.sub(/\AParliamentary Obligation for (.+)\z/) { "Парламентское обязательство по запуску #{Regexp.last_match(1)}." }
      end
    end
  end
end
