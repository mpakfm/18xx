# frozen_string_literal: true

module OrdinaryRules
  def track_pattern(actions, source)
    conditions = {
      true => ['', ''], false => nil, nil => nil,
      not_if_upgraded: [' unless already upgraded', ' до первого улучшения'],
      not_if_upgraded_or_city: [' unless already upgraded or a city was laid', ' если ещё не улучшали и не клали город'],
    }
    return unless actions.all? { |a| conditions.key?(a[:lay]) && conditions.key?(a[:upgrade]) }

    detail = [false, true].map do |ru|
      actions.map.with_index(1) do |a, index|
        labels = []
        labels << (ru ? 'укладка' : 'lay') + conditions[a[:lay]][ru ? 1 : 0] if a[:lay]
        labels << (ru ? 'улучшение' : 'upgrade') + conditions[a[:upgrade]][ru ? 1 : 0] if a[:upgrade]
        labels << "#{ru ? 'доплата' : 'surcharge'} #{@game.format_currency(a[:cost])}" if a[:cost].to_i.positive?
        labels << (ru ? 'другой гекс' : 'different hex') if a[:cannot_reuse_same_hex]
        "#{index}. #{labels.join(' / ')}"
      end.join("\n")
    end
    add('track', ["Up to #{actions.size} ordinary track actions", "Обычных действий с путями: до #{actions.size}"], source, detail)
  end

  # These methods implement distinct price schedules. Match the method owner
  # so a variant that overrides the schedule does not inherit the wrong answer.
  def dividend_thresholds(step)
    source = step.method(:share_price_change)
    pair = case source.owner.name
           when 'Engine::Game::G1822::Step::Dividend'
             ['Major: move right at 1× and 2× price. A paying minor moves once.',
              'Мажор: вправо при 1× и 2× курса. У минора положительная выплата даёт один шаг.']
           when 'Engine::Game::G1822PNW::Step::Dividend'
             ['Major: right at 1× and 2×, also at 3× when price is at most $150. A paying minor moves once.',
              'Мажор: вправо при 1× и 2×, также при 3×, если курс до $150 включительно. У минора положительная выплата даёт один шаг.']
           when 'Engine::Game::G1817::Step::Dividend'
             ['Right once at 1× price or twice at 2×. Use $40 in acquisition.',
              'Вправо на одно деление при 1× курса и на два при 2×. В зоне поглощения для сравнения берут $40.']
           when 'Engine::Game::G1846::Step::Dividend'
             ['Left below half price. Right at 1× and 2×, also at 3× if price is at least $165.',
              'Влево при выплате ниже половины курса. Вправо при 1× и 2×, также при 3×, если курс не ниже $165.']
           when 'Engine::Game::G18ZOO::Step::Dividend'
             ['One move right on reaching the company’s revenue threshold', 'Одно деление вправо при достижении порога выручки компании']
           when 'Engine::Game::G1858::Step::Dividend'
             ['Right once if ten times the dividend per share reaches the share price', 'Вправо на одно деление, если десять дивидендов на акцию в сумме достигают курса']
           when 'Engine::Game::G1837::Step::Dividend'
             ['Full payout moves right, a positive partial payout moves diagonally down and right',
              'Полная выплата двигает вправо, положительная частичная выплата — по диагонали вниз и вправо']
           end
    return unless pair
    add('payout-price', pair, location(source))
    add('withhold-price', ['One space left for a share corporation', 'Для акционерной корпорации одно деление влево'],
        location(source.owner.name.include?('G18ZOO') ? step.method(:withhold) : source))
  end

  def stock_details(round, step)
    pool = @game.share_pool
    if standard?(pool, :change_president, Engine::SharePool) && standard?(pool, :transfer_shares, Engine::SharePool)
      add('pres-swap', ['The successor exchanges ordinary shares for the presidency', 'Преемник обменивает обычные акции на президентский сертификат'], location(pool.method(:change_president)))
      if standard?(pool, :distance, Engine::SharePool) && !@game.respond_to?(:player_distance_for_president)
        add('pres-tie', ['The incumbent wins a tie. For a transfer, the closest eligible player in turn order wins.', 'При равенстве долей президент сохраняет пост. При смене выбирают ближайшего по порядку хода претендента с нужной долей.'], location(pool.method(:transfer_shares)))
      end
      if standard?(@game, :init_share_pool, Engine::Game::Base)
        pair = @klass::PRESIDENT_SALES_TO_MARKET ? ['The pool may hold the presidency', 'Президентский сертификат может оказаться в рынке'] :
          ['No direct sale of the presidency to the pool in ordinary trading', 'В обычных торгах нельзя напрямую сбросить президентский сертификат в рынок']
        add('pres-pool', pair, reference(:PRESIDENT_SALES_TO_MARKET))
      end
    end
    if standard?(@game.stock_market, :move, Engine::StockMarket)
      add('stack-order', ['An arriving marker joins the back of the stack', 'Пришедший маркер встаёт в конец стопки'], location(@game.stock_market.method(:move)))
    end
    if standard?(step, :can_buy_multiple?, Engine::Step::BuySellParShares) && standard?(step, :can_buy?, Engine::Step::BuySellParShares)
      multiple = @game.stock_market.market.flatten.compact.any?(&:buy_multiple?)
      pair = multiple ? ['Usually one. Multiple purchases are possible for one corporation on marked market spaces.',
                         'Обычно один. На специальных делениях биржи можно покупать несколько сертификатов одной компании.'] :
                        ['One regular certificate per purchase turn', 'Один обычный сертификат за ход покупки']
      add('multiple-buy', pair, location(step.method(:can_buy_multiple?)))
    end
    if standard?(step, :can_sell?, Engine::Step::BuySellParShares) && standard?(step, :can_sell_order?, Engine::Step::BuySellParShares)
      restricted = @klass::SELL_BUY_ORDER == :sell_buy
      pair = restricted ? ['No, sales must precede the purchase', 'Нет, продажи должны предшествовать покупке'] :
        ['A sale after buying is possible, subject to sale timing, market capacity and presidency', 'После покупки продажа возможна с учётом срока продажи, места в рынке и президентства']
      add('buy-then-sell', pair, location(step.method(:can_sell?)))
    end
    if standard?(step, :purchasable_companies, Engine::Step::BuySellParShares) && standard?(step, :actions, Engine::Step::BuySellParShares)
      phases = @game.phase.phases.select { |p| Array(p[:status]).include?('can_buy_companies_from_other_players') }.map { |p| p[:name] }
      pair = phases.empty? ? ['No direct private purchases from other players on the ordinary stock turn', 'В обычный фондовый ход нельзя купить приватку у другого игрока'] :
        ["Permitted on a buy action in phases #{phases.join(', ')}", "Можно действием покупки в фазах #{phases.join(', ')}"]
      %w[private-sr private-transfer].each { |id| add(id, pair, location(step.method(:purchasable_companies))) }
    end
    if step.is_a?(Engine::Game::G1817::Step::BuySellParShares) && standard?(step, :win_bid, Engine::Game::G1817::Step::BuySellParShares)
      add('float', ['Win the company auction and complete formation', 'Выиграть аукцион за компанию и завершить её открытие'], location(step.method(:win_bid)))
    end
    if round.steps.none? { |s| s.respond_to?(:process_buy_company) }
      add('private-sr', ['No player-to-player private purchase action in the stock round', 'В фондовом раунде нет действия покупки приватки у игрока'], location(@game.method(:stock_round)))
    end
  end

  def purchase_details(step)
    return unless step

    if standard?(step, :buyable_trains, Engine::Step::Train) && standard?(@game, :can_buy_train_from_others?, Engine::Game::Base)
      allowed = @klass::ALLOW_TRAIN_BUY_FROM_OTHERS
      pair = allowed ? ['Yes, for trains available for transfer', 'Да, если поезд доступен для передачи'] : ['No purchases from other corporations', 'Покупка у другой компании запрещена']
      add('intercompany', pair, reference(:ALLOW_TRAIN_BUY_FROM_OTHERS))
      if @klass::EBUY_DEPOT_TRAIN_MUST_BE_CHEAPEST && standard?(step, :ebuy_offer_only_cheapest_depot_train?, Engine::Step::Train)
        add('emergency-train', ['From the depot: the cheapest eligible train', 'Из депо — самый дешёвый подходящий поезд'], reference(:EBUY_DEPOT_TRAIN_MUST_BE_CHEAPEST))
      end
    end
    if @game.minors.any? && standard?(step, :can_entity_buy_train?, Engine::Step::Train) && standard?(step, :actions, Engine::Step::BuyTrain)
      add('minor-train', ['Minors cannot buy a train in the ordinary train step', 'Минор не покупает поезда на обычном шаге покупки'], location(step.method(:can_entity_buy_train?)))
    end
    depot = @game.depot
    last = depot.upcoming.last
    if last && standard?(depot, :depot_trains, Engine::Depot) && standard?(depot, :available_upcoming_trains, Engine::Depot)
      phase = last.available_on
      pair = phase ? ["#{last.name}: offered from phase #{phase}, or earlier if first in the queue", "#{last.name}: с фазы #{phase} либо раньше, если он уже первый в очереди"] :
                     ["#{last.name}: when it reaches the front of the depot", "#{last.name}: когда очередь депо дойдёт до этого типа"]
      add('final-train', pair, location(depot.method(:depot_trains)), @sample)
    end
    if standard?(step, :process_buy_train, Engine::Step::BuyTrain) && standard?(step, :buyable_trains, Engine::Step::Train) && standard?(step, :actions, Engine::Step::BuyTrain)
      add('multi-train', ['May buy again while eligible and below the train limit', 'Можно покупать ещё, пока позволяют деньги, доступность и лимит поездов'], location(step.method(:process_buy_train)))
    end
  end

  def route_details(round)
    step = round.steps.find { |s| s.is_a?(Engine::Step::Route) }
    return unless step

    if standard?(step, :process_run_routes, Engine::Step::Route)
      add('max-revenue', ['The site validates the submitted routes without checking for a higher total',
                          'Сайт проверяет заявленные маршруты. Более доходную комбинацию он автоматически не ищет.'], location(step.method(:process_run_routes)))
    end
    if standard?(@game, :check_connected, Engine::Game::Base) && standard?(@game, :check_other, Engine::Game::Base)
      add('blocked-end', ['A rival-blocked city may be an endpoint on an otherwise legal run', 'Заблокированный соперниками город может быть концом допустимого маршрута'], location(@game.method(:check_connected)))
      add('blocked-through', ['Ordinary routes cannot cross a city entirely occupied by rivals', 'Обычный маршрут не проходит сквозь город, полностью занятый чужими жетонами'], 'lib/engine/part/city.rb#L37')
      add('same-hex', ['Separate stops on one tile can count if the route is legal and does not repeat a stop group',
                       'Разные остановки одного тайла возможны, если путь допустим и не повторяет группу остановок'], 'lib/engine/route.rb#L353')
    end
    if standard?(@game, :check_overlap, Engine::Game::Base)
      add('route-extras', ['Distinct routes may meet at stations but cannot reuse a track segment',
                           'Маршруты могут встретиться на станции, но не могут повторно использовать один и тот же участок пути'], location(@game.method(:check_overlap)))
    end
    if standard?(@game, :check_distance, Engine::Game::Base)
      rows = @game.depot.trains.uniq(&:name).filter_map do |train|
        next if train.distance.nil?
        segments = Array(train.distance)
        counts = if train.distance.is_a?(Numeric)
                   [train.distance.to_s, train.distance.to_s]
                 else
                   town = segments.find { |part| part.is_a?(Hash) && Array(part['nodes']).include?('town') }
                   next unless town
                   [town['visit'] || town['pay'], town['pay']].map(&:to_s)
                 end
        "#{train.name} → #{counts.join(' / ')}"
      end
      if rows.any?
        add('town-stops', ['Town stop limits by train', 'Лимиты остановок в посёлках по типам поездов'], location(@game.method(:check_distance)),
            ["Visit / pay. A shared limit can also include other stop types.\n#{rows.join("\n")}",
             "Посетить / оплатить. Лимит может быть общим с другими типами остановок.\n#{rows.join("\n")}"])
      end
    end
    double = round.steps.find { |s| s.respond_to?(:process_double_head_trains) }
    if !double && standard?(@game, :route_trains, Engine::Game::Base) && standard?(step, :process_run_routes, Engine::Step::Route) && standard?(@game, :train_help, Engine::Game::Base)
      add('double-head', ['The ordinary route action assigns a separate route to each train',
                          'В обычном действии проезда каждому поезду назначают свой маршрут'], location(step.method(:process_run_routes)))
    end
    if double
      add('double-head', ['Yes, using the train-combination action', 'Да, отдельным действием сцепки поездов'], location(double.method(:process_double_head_trains)))
    end
  end

  def ordinary_operations(round, track, dividend)
    if standard?(track, :available_hex, Engine::Step::Track) && standard?(track, :tracker_available_hex, Engine::Step::Tracker)
      add('first-tile', ['An eligible hex connected to the corporation, subject to blocks and tile limits', 'На доступном из сети компании гексе с учётом блокировок и доступных тайлов'], location(track.method(:tracker_available_hex)))
    end
    if standard?(@game, :operating_order, Engine::Game::Base) && @corporations.all? { |c| standard?(c, :sort_order_key, Engine::Corporation) }
      add('or-order', ['Floated minors first, then corporations in descending share price', 'Сначала запущенные миноры, затем корпорации по убыванию курса'], location(@game.method(:operating_order)))
    end
    if standard?(dividend, :holder_for_corporation, Engine::Step::Dividend) && standard?(dividend, :corporation_dividends, Engine::Step::Dividend)
      caps = @corporations.map(&:capitalization).uniq
      if caps == [:incremental]
        pair = ['On its own treasury shares', 'По собственным акциям в казне']
      elsif caps == [:full]
        pair = ['On shares in the market pool', 'По акциям в рынке']
      else
        pair = ['Treasury shares under incremental funding, market shares otherwise', 'При поэтапной капитализации по акциям в казне, иначе по акциям в рынке']
      end
      add('treasury-revenue', pair, location(dividend.method(:holder_for_corporation)))
    end
    if track && standard?(@game, :upgrades_to?, Engine::Game::Base) && standard?(@game, :upgrades_to_correct_city_town?, Engine::Game::Base)
      add('town-upgrade', ['Ordinary upgrades preserve the number of towns', 'При обычном улучшении число посёлков сохраняется'], location(@game.method(:upgrades_to_correct_city_town?)))
    end
    if @game.respond_to?(:redeemable_shares)
      redeem = round.steps.find { |s| s.is_a?(Engine::Step::IssueShares) }
      if redeem && !standard?(@game, :redeemable_shares, Engine::Game::Base)
        add('corporate-shares', ['A corporation may redeem eligible shares of its own', 'Компания может выкупать собственные акции при выполнении условий'], location(@game.method(:redeemable_shares)))
      elsif round.steps.none? { |s| s.respond_to?(:process_buy_shares) }
        add('corporate-shares', ['No ordinary share purchase action in the operating round', 'В операционном раунде нет обычного действия покупки акций'], location(@game.method(:operating_round)))
      end
    end
    closing = @game.companies.filter_map do |co|
      abilities = co.all_abilities.select { |a| a.respond_to?(:closed_when_used_up) && a.closed_when_used_up }
      co.id unless abilities.empty?
    end
    unless closing.empty?
      names = closing.join(', ')
      add('private-use', ["Close on exhausting a marked ability: #{names}", "Закрываются после исчерпания отмеченной способности: #{names}"], reference(:COMPANIES), @sample)
    end
    txn = round.steps.find { |s| s.is_a?(Engine::Step::BuyTrain) }
    if standard?(txn, :buy_train_action, Engine::Step::Train)
      add('trade-public', ['Train purchase prices appear in the shared game log', 'Цены покупки поездов видны в общем журнале партии'], location(txn.method(:buy_train_action)))
    end
    discard = round.steps.find { |s| s.is_a?(Engine::Step::DiscardTrain) }
    if standard?(discard, :process_discard_train, Engine::Step::DiscardTrain) && round.steps.none? { |s| s.respond_to?(:process_scrap_train) || s.respond_to?(:process_sell_train) }
      add('sell-train', ['No payment for compulsory train discards', 'За обязательный сброс поезда денег не дают'], location(discard.method(:process_discard_train)))
    end
    exchanges = @game.companies.select { |co| co.all_abilities.any? { |a| a.type == :exchange } }.map(&:id)
    if exchanges.any?
      add('private-other', ["Privates with a share-exchange ability: #{exchanges.join(', ')}",
                            "Приватки с возможностью обмена на акции: #{exchanges.join(', ')}"], reference(:COMPANIES), @sample)
    end
    buy = round.steps.find { |s| s.is_a?(Engine::Step::BuyCompany) }
    if standard?(buy, :can_buy_company?, Engine::Step::BuyCompany)
      phases = @game.phase.phases.select { |p| Array(p[:status]).include?('can_buy_companies') }.map { |p| p[:name] }
      if phases.any?
        add('private-corp', ["Ordinary purchases in phases #{phases.join(', ')}", "Обычная покупка в фазах #{phases.join(', ')}"], location(buy.method(:can_buy_company?)))
      end
    end
    closers = @game.depot.trains.select { |t| t.events.any? { |e| e['type'] == 'close_companies' } }.map(&:name).uniq
    unless closers.empty?
      add('private-close', ["General private closure event on #{closers.join(', ')}", "Общее закрытие приваток вызывает #{closers.join(', ')}"],
          location(@game.method(:event_close_companies!)), ['Specific privates can close earlier or survive under their own rules.', 'Отдельные приватки могут закрыться раньше или пережить общее закрытие.'])
    end
  end
end
