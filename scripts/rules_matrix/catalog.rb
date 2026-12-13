# frozen_string_literal: true

# Run from the repository root with ruby scripts/rules_matrix/catalog.rb.
# Read the actual starting position. A subclass overriding a standard rule
# needs its own answer; an inherited constant alone cannot establish one.
require_relative '../../lib/engine'
require 'json'
require_relative 'ordinary_rules'
require_relative 'formation'

class ClubRulesCatalog
  include OrdinaryRules
  include Formation

  BASE = Engine::Game::Base
  SALE_TIMING = {
    first: ['After the first stock round', 'После первого фондового раунда'],
    after_sr_floated: ['After the stock round of flotation', 'После фондового раунда, в котором произошёл флоат'],
    operate: ['After the corporation operates', 'После того как компания отработала'],
    full_or_turn: ['After the corporation finishes an operating turn', 'После первого полного операционного хода компании'],
    p_any_operate: ['President immediately, other holders after operation', 'Президент может сразу, остальные после первого операционного хода'],
    any_time: ['From the first stock round', 'С первого фондового раунда'],
    round: ['In a later stock round than the purchase', 'Со следующего фондового раунда после покупки'],
  }.freeze
  SELL_ORDER = {
    sell_buy: ['Sell, then buy', 'Продажи, затем покупка'],
    sell_buy_sell: ['Sell, buy, sell', 'Продажи, покупка, затем снова продажи'],
    sell_buy_or_buy_sell: ['Sell then buy, or buy then sell', 'Продажи и покупка в любом из двух порядков'],
  }.freeze
  SALE_MOVES = {
    down_share: ['Down per share', 'Вниз за каждую акцию'], down_per_10: ['Down per 10%', 'Вниз за каждые 10%'],
    down_block: ['Down per block sold', 'Вниз за пакет'], left_block: ['Left per block sold', 'Влево за пакет'],
    left_share: ['Left per share', 'Влево за акцию'], left_share_pres: ['Left per share sold by the president', 'Влево за каждую акцию, проданную президентом'],
    down_block_pres: ['Down per block sold by the president', 'Вниз за пакет, проданный президентом'],
    left_block_pres: ['Left per block sold by the president', 'Влево за пакет, проданный президентом'],
    left_per_10_if_pres_else_left_one: ['President: left per 10%. Others: left once', 'Президент — влево за каждые 10%. Остальные — влево один раз'],
    none: ['No price movement', 'Курс не меняется'],
  }.freeze
  HOME = { par: ['When setting par', 'При назначении номинала'], float: ['At float', 'При флоате'],
           operate: ['On its first operating turn', 'В первый операционный ход компании'],
           operating_round: ['At the start of its first OR', 'В начале первого ОР компании'] }.freeze
  BUILD = { permissive: ['Use of the new track is optional', 'Компания может не использовать новый путь'],
            restrictive: ['The company must reach new track', 'Новый путь должен быть доступен компании'],
            semi_restrictive: ['Reach new track or change the value of a connected stop', 'Новый доступный путь или изменение дохода доступной остановки'],
            city_permissive: ['A city tile or new reachable track', 'Тайл города или новый доступный путь'],
            station_restrictive: ['New reachable track is required on plain track tiles', 'На тайле без станций нужен новый доступный путь'] }.freeze
  TIMING = { immediate: ['After the triggering action', 'Сразу после действия'], current_round: ['Finish this round', 'Доиграть текущий раунд'],
             current_or: ['Finish the current or next OR', 'Доиграть текущий или ближайший ОР'],
             full_or: ['At the end of the OR set', 'В конце серии ОР'],
             one_more_full_or_set: ['Play one additional OR set', 'Доиграть ещё одну полную серию ОР'] }.freeze
  COLORS = { yellow: 'жёлтый', green: 'зелёный', brown: 'коричневый', gray: 'серый', grey: 'серый', blue: 'синий',
             purple: 'фиолетовый', pink: 'розовый', orange: 'оранжевый', red: 'красный', white: 'белый',
             sepia: 'сепия', black: 'чёрный' }.freeze

  attr_reader :answers

  def initialize(meta)
    @meta = meta
    @klass = Engine.game_by_title(meta.title)
    @answers = {}
  end

  def location(callable)
    file, line = callable.source_location
    "#{file.delete_prefix(File.expand_path('../..', __dir__) + '/')}#L#{line}"
  end

  def reference(key)
    found = @klass.const_source_location(key)
    lookup = { CERT_LIMIT: :game_cert_limit, TILES: :game_tiles, TRAINS: :game_trains, PHASES: :game_phases,
               CORPORATIONS: :game_corporations, COMPANIES: :game_companies, STARTING_CASH: :init_starting_cash }
    method = lookup[key]
    return location(@game.method(method)) if method && @game.respond_to?(method, true) && (!found || !standard?(@game, method, BASE))
    raise "Missing source for #{@meta.title} #{key}" unless found
    file, line = found
    "#{file.delete_prefix(File.expand_path('../..', __dir__) + '/')}#L#{line}"
  end

  def add(id, texts, source, details = nil)
    return unless texts

    @answers[id] = [texts, source, details].compact
  end

  def standard?(object, method, owner)
    object && object.respond_to?(method, true) && object.method(method).owner == owner
  end

  def group_values(entries)
    entries.group_by(&:last).map { |value, pairs| "#{pairs.map(&:first).join(', ')} → #{value}" }.join("\n")
  end

  def by_player(key, entries, source)
    return if entries.empty?

    value = entries.values.uniq.one? ? entries.values.first : group_values(entries)
    add(key, [value, value], source, ['Starting values. Where counts are shown, read players → value.',
                                      'Значения при подготовке. Если указано несколько составов, читайте «игроки → значение».'])
  end

  def quantities(pieces, unit)
    pieces.map { |name, count| "#{name} × #{count}" }.join(unit)
  end

  def build
    rules = @meta::OPTIONAL_RULES.map { |rule| rule[:short_name] || rule[:sym].to_s }
    add('variants', rules.empty? ? ['No optional rule switches', 'Дополнительных опций нет'] :
      ["#{rules.size} · #{rules.join(', ')}", "#{rules.size} · #{rules.join(', ')}"], reference(:OPTIONAL_RULES))
    counts = Range.new(*@meta::PLAYER_RANGE.minmax)
    unless @meta.title == '18ZOO' # This title requires a map; each map has its own entry.
      collect_games(counts)
      collect_position if @game
    else
      add('float', ['Select a map (A–F) for its flotation rules', 'Выберите карту A–F для её условий флоата'],
          location(@meta.method(:check_options)))
    end
    @answers
  end

  def collect_games(counts)
    cash = {}
    certs = {}
    bank = {}
    counts.sort_by { |n| [(4 - n).abs, n] }.each do |n|
      begin
        game = @klass.new((1..n).map(&:to_s), seed: 1, id: '1')
      rescue Engine::GameError => e
        raise unless e.message.include?('does not support')
        next
      end
      @sample_count ||= n
      @game ||= game
      cash[n] = game.players.map { |p| game.format_currency(p.cash) }.uniq.join(' / ')
      visible = game.method(:show_game_cert_limit?)
      holders = game.players.select { |p| visible.arity.zero? ? visible.call : visible.call(p) }
      certs[n] = holders.map { |p| game.cert_limit(p) }.uniq.join(' / ') unless holders.empty?
      bank[n] = game.unlimited_bank? ? '∞' : game.format_currency(game.send(:bank_starting_cash))
    end
    return unless @game

    by_player('starting-cash', cash.sort.to_h, reference(:STARTING_CASH))
    if cash.key?(4)
      by_player('cash', cash.slice(4), reference(:STARTING_CASH))
    else
      add('cash', ['No standard four-player setup', 'Штатного расклада на четверых нет'], reference(:PLAYER_RANGE))
    end
    by_player('cert-limit', certs.sort.to_h, reference(:CERT_LIMIT))
    by_player('bank-size', bank.sort.to_h, reference(:BANK_CASH))
  end

  def stock(round)
    return unless round

    step = round.steps.find { |s| s.is_a?(Engine::Step::BuySellParShares) }
    if standard?(round, :finished?, Engine::Round::Stock)
      add('stock-end', ['All active players have passed', 'Все оставшиеся игроки спасовали'], location(round.method(:finished?)))
    end
    return unless step

    stock_details(round, step)
    if standard?(step, :can_sell_order?, Engine::Step::BuySellParShares)
      add('trade-order', SELL_ORDER[@klass::SELL_BUY_ORDER], reference(:SELL_BUY_ORDER))
    end
    if standard?(@game, :check_sale_timing, BASE) && standard?(step, :can_sell?, Engine::Step::BuySellParShares)
      %w[sell-timing first-sale].each { |id| add(id, SALE_TIMING[@klass::SELL_AFTER], reference(:SELL_AFTER)) }
    end
    if standard?(@game, :market_share_limit, BASE) && @klass::SOLD_SHARES_DESTINATION == :bank
      value = "#{@klass::MARKET_SHARE_LIMIT}%"
      add('pool-limit', [value, value], reference(:MARKET_SHARE_LIMIT))
    end
    if standard?(@game, :sell_movement, BASE)
      add('sale-price', SALE_MOVES[@klass::SELL_MOVEMENT], reference(:SELL_MOVEMENT))
    end
    if standard?(round, :finish_round, Engine::Round::Stock) && standard?(@game, :sold_out_increase?, BASE) && standard?(@game, :sold_out_stock_movement, BASE)
      text = @klass::SOLD_OUT_INCREASE ? ['One upward move, subject to the market edge', 'Одно движение вверх с учётом границы биржи'] : ['No sold-out increase', 'Раскупленные акции не повышают курс']
      add('sold-out', text, reference(:SOLD_OUT_INCREASE))
    end
    if standard?(step, :get_par_prices, Engine::Step::BuySellParShares)
      prices = @game.stock_market.par_prices.map(&:price).uniq.sort.map { |v| @game.format_currency(v) }.join(', ')
      add('par', ["Opening par spaces: #{prices}", "Стартовые номиналы на бирже: #{prices}"], location(step.method(:get_par_prices))) unless prices.empty?
    end
    if step.respond_to?(:process_short)
      add('short', ['A short-sale action exists. Eligibility depends on the corporation and phase.', 'Шорт предусмотрен. Доступность зависит от компании и фазы.'], location(step.method(:process_short)))
    elsif round.steps.none? { |s| s.respond_to?(:process_short) }
      add('short', ['No short-sale action in the stock round', 'В фондовом раунде нет действия «шорт»'], location(@game.method(:stock_round)))
    end
  end

  def collect_position
    @corporations = @game.corporations
    n = @sample_count
    @sample = ["Starting position with #{n} player(s), seed 1 and default options.",
               "Стартовая позиция при числе игроков #{n}, расклад № 1, стандартные опции."]
    formation_rule
    if @meta.title.start_with?('Rolling Stock')
      %w[track first-tile upgrade town-upgrade token-price token-count token-place home-timing blocked-end blocked-through
         route-extras same-hex double-head town-stops max-revenue train minor-train intercompany sell-train emergency-train
         final-train multi-train train-roster tile-roster].each do |id|
        add(id, ['No map, track or train depot', 'В игре нет карты путей и депо поездов'], location(@game.method(:setup)))
      end
      return
    end
    if @game.minors.empty? && @corporations.none? { |c| c.type == :minor } && @game.send(:game_minors).empty? && @klass::CORPORATIONS.none? { |c| c[:type] == :minor }
      # This describes setup only. Minors may still appear later in a special phase.
      add('minor-train', ['No minor railway in the initial setup', 'В начальном раскладе миноров нет'], reference(:MINORS))
    end
    inventory
    corporations
    events
    opening = @game.round.steps.find { |step| step.is_a?(Engine::Step::WaterfallAuction) }
    if standard?(opening, :all_passed!, Engine::Step::WaterfallAuction)
      add('opening-discount', ['The cheapest private drops by 5 when all pass without a purchase', 'Если все пасуют без покупки, самая дешёвая приватка дешевеет на 5'], location(opening.method(:all_passed!)))
    end
    if standard?(opening, :placement_bid, Engine::Step::WaterfallAuction)
      add('advance-bids', ['Yes, bids can wait on later privates', 'Да, на следующие приватки можно делать предварительные ставки'], location(opening.method(:placement_bid)))
    end
    stock(round_for(:stock_round))
    operating(round_for(:operating_round, 1))
    add('player-public', ['Personal cash is shown on the player card', 'Личные деньги видны на карточке игрока'], 'assets/app/view/game/player.rb#L108')
    add('corp-public', ['Treasury cash is shown on the corporation card', 'Касса видна на карточке компании'], 'assets/app/view/game/corporation.rb#L294') if @corporations.any?
    add('bank-public', ['The bank panel shows the balance or an unlimited bank', 'На карточке банка показан остаток или безлимитный банк'], 'assets/app/view/game/bank.rb#L38')
    if standard?(@game, :player_value, BASE)
      add('score', ['Corporate cash is excluded from personal wealth', 'Касса компании не входит в личный результат'], location(@game.method(:player_value)))
    end
  end

  # Some titles require an existing preceding round or an additional argument.
  # Their game-specific steps need a separate check in a legal position.
  def round_for(method, *args)
    return unless @game.respond_to?(method, true)
    @game.send(method, *args)
  rescue ArgumentError, NoMethodError, Engine::GameError => e
    warn "#{@meta.title}: #{method}: #{e.class}"
    nil
  end

  def inventory
    groups = @game.depot.trains.group_by { |train| [train.name, @game.format_currency(train.price)] }
    unless groups.empty?
      detail = [false, true].map do |ru|
        lines = groups.map do |(name, price), trains|
          train = trains.first
          options = train.variants.keys.reject { |other| other.to_s == name }
          terms = ["#{name} × #{train.unlimited ? '∞' : trains.size} (#{price})"]
          terms << "#{ru ? 'варианты' : 'variants'} #{options.join(', ')}" unless options.empty?
          terms << "#{ru ? 'списывается при' : 'rusts on'} #{Array(train.rusts_on).join('/')}" if train.rusts_on
          terms << "#{ru ? 'устаревает при' : 'obsolete on'} #{Array(train.obsolete_on).join('/')}" if train.obsolete_on
          terms.join(' · ')
        end
        ([@sample[ru ? 1 : 0]] + lines).join("\n")
      end
      add('train-roster', ["#{groups.size} train types in the starting depot", "Типов поездов в стартовом депо: #{groups.size}"],
          reference(:TRAINS), detail)
    end
    tiles = @game.tiles.group_by(&:name)
    unless tiles.empty?
      list = quantities(tiles.map { |name, copies| [name, copies.first.unlimited ? '∞' : copies.size] }, ', ')
      add('tile-roster', ["#{tiles.size} different tile IDs", "Разных номеров тайлов: #{tiles.size}"], reference(:TILES), @sample.map { |s| "#{s}\n#{list}" })
    end
    phases = @game.phase&.phases || []
    unless phases.empty?
      detail = [false, true].map do |ru|
        phases.map do |p|
          colors = Array(p[:tiles]).map { |c| ru ? COLORS.fetch(c, c.to_s) : c.to_s }
          trigger = Array(p[:on]).join('/')
          limit = p[:train_limit]
          limit = limit.map { |type, value| "#{type} #{value}" }.join(', ') if limit.is_a?(Hash)
          [p[:name], trigger.empty? ? nil : "#{ru ? 'поезд' : 'train'} #{trigger}", colors.join(', '),
           p[:operating_rounds] && "#{ru ? 'ОР' : 'OR'} × #{p[:operating_rounds]}",
           limit && "#{ru ? 'лимит поездов' : 'train limit'} #{limit}"].compact.join(' · ')
        end.join("\n")
      end
      sequence = phases.map { |phase| phase[:name] }.join(' → ')
      add('phase-table', [sequence, sequence], reference(:PHASES), detail)
    end
    items = @game.companies.flat_map do |co|
      co.all_abilities.select { |a| a.type == :blocks_hexes }.flat_map { |a| a.hexes.map { |hex| [co.id, hex.respond_to?(:id) ? hex.id : hex] } }
    end
    unless items.empty?
      lines = items.group_by(&:first).map { |id, pairs| "#{id} · #{pairs.map(&:last).join(', ')}" }.join("\n")
      add('private-block', ['See the list of private blockers', 'Список приваток с блокировкой'], reference(:COMPANIES), @sample.map { |s| "#{s}\n#{lines}" })
    end
    supplies = @game.companies.flat_map do |co|
      co.all_abilities.filter_map { |a| [co.id, a.start_count] if a.start_count && a.start_count.positive? }
    end
    if supplies.any?
      list = supplies.group_by(&:first).map { |id, pairs| "#{id} → #{pairs.map(&:last).join(' / ')}" }.join("
")
      add('other-stock', ['Limited-use private abilities at setup', 'Запас использований приваток в стартовом раскладе'], reference(:COMPANIES),
          ["Counters for individual abilities by private.
#{list}", "Число использований отдельных способностей по приваткам.
#{list}"])
    end
    if @game.loans.any?
      n = @game.loans.size
      add('other-stock', ["#{n} loan certificates at setup", "Заёмных сертификатов на старте: #{n}"], location(@game.method(:init_loans)), @sample)
    end
  end

  def corporations
    corps = @corporations
    return if corps.empty?

    info = corps.select(&:floatable)
    if info.any? && info.all? { |c| standard?(c, :floated?, Engine::Corporation) }
      list = group_values(info.map { |c| [c.id, "#{c.float_percent}%"] })
      en = 'Initial flotation thresholds by corporation'
      ru = 'Стартовые пороги флоата по компаниям'
      percents = info.map(&:float_percent).uniq.sort.map { |n| "#{n}%" }.join(' / ')
      add('float', ["#{percents} · #{en}", "#{percents} · #{ru}"], location(info.first.method(:floated?)), @sample.map { |s| "#{s}\n#{list}" })
    end
    limits = corps.map { |c| [c.id, "#{c.max_ownership_percent}%"] }
    add('ownership', ['Standard holding limits by corporation', 'Обычные лимиты владения по компаниям'], reference(:CORPORATIONS),
        [group_values(limits) + "\nMarket spaces and special abilities can change the limit.", group_values(limits) + "\nОсобые деления биржи и способности могут менять лимит."])
    costs = corps.filter_map { |c| [c.id, c.tokens.map { |t| @game.format_currency(t.price) }.join(' / ')] unless c.tokens.empty? }
    add('token-price', ['Printed token prices by corporation', 'Цены жетонов на карточках компаний'], reference(:CORPORATIONS),
        @sample.map { |s| "#{s}\n#{group_values(costs)}" }) unless costs.empty?
    if standard?(@game, :float_corporation, BASE)
      caps = corps.map(&:capitalization).uniq
      if caps == [:full]
        sizes = corps.map(&:total_shares).uniq
        formula = sizes.map { |n| "#{n}×" }.join(' / ')
        add('capital', ["#{formula} par", "#{formula} номинал"], location(@game.method(:float_corporation)))
      elsif caps == [:incremental]
        add('capital', ['Incremental funding as shares are sold', 'Поэтапно по мере продажи акций'], location(@game.method(:float_corporation)))
      end
    end
    if standard?(@game, :place_home_token, BASE)
      %w[home-at-float home-timing].each { |id| add(id, HOME[@klass::HOME_TOKEN_TIMING], reference(:HOME_TOKEN_TIMING)) }
    end
  end

  def events
    checks = @game.send(:game_end_check_values)
    %w[bank-or bank-sr price-end].each do |id|
      key = id == 'price-end' ? :stock_market : :bank
      next unless standard?(@game, :game_end_check, BASE) && standard?(@game, :game_end_timing, BASE)
      if checks.key?(key)
        next unless standard?(@game, :"game_end_check_#{key}?", BASE)
        add(id, TIMING[checks[key]], reference(:GAME_END_CHECK))
      else
        add(id, ['No separate end trigger for this event in the club rules', 'В реализации клуба для этого события нет отдельного условия окончания'], location(@game.method(:game_end_check_values)))
      end
    end
    if checks[:bankrupt] == :immediate && @klass::BANKRUPTCY_ALLOWED && standard?(@game, :game_end_check_bankrupt?, BASE) && standard?(@game, :bankruptcy_limit_reached?, BASE)
      texts = @klass::BANKRUPTCY_ENDS_GAME_AFTER == :one ? ['The first bankruptcy ends play immediately', 'Первое банкротство сразу завершает партию'] :
        ['Play ends once only one solvent player remains', 'Партия завершается, когда остаётся один платёжеспособный игрок']
      add('bankrupt', texts, reference(:BANKRUPTCY_ENDS_GAME_AFTER))
    end
  end

  def operating(round)
    return unless round

    track = round.steps.find { |s| s.is_a?(Engine::Step::Track) }
    token = round.steps.find { |s| s.is_a?(Engine::Step::Token) }
    dividend = round.steps.find { |s| s.is_a?(Engine::Step::Dividend) }
    train_steps = round.steps.select { |s| s.is_a?(Engine::Step::BuyTrain) }
    train = train_steps.find { |s| s.class.name.split('::').last == 'BuyTrain' } || train_steps.last
    purchase_details(train)
    route_details(round)
    ordinary_operations(round, track, dividend)
    if standard?(track, :check_track_restrictions!, Engine::Step::Tracker)
      add('upgrade', BUILD[@klass::TRACK_RESTRICTION], reference(:TRACK_RESTRICTION))
    end
    if track && standard?(@game, :tile_lays, BASE)
      ordinary = @klass::TILE_LAYS
      if ordinary == [{ lay: true, upgrade: true, cost: 0 }]
        add('track', ['One ordinary lay or upgrade', 'Одна обычная укладка или улучшение'], reference(:TILE_LAYS))
      elsif ordinary.any?
        track_pattern(ordinary, reference(:TILE_LAYS))
      end
    end
    if standard?(token, :process_place_token, Engine::Step::Token) && round.steps.count { |s| s.is_a?(Engine::Step::Token) } == 1
      add('token-count', ['One ordinary token action', 'Одна обычная постановка жетона'], location(token.method(:process_place_token)))
    end
    if standard?(token, :available_hex, Engine::Step::Token) && standard?(token, :place_token, Engine::Step::Tokener)
      add('token-place', ['A connected, tokenable city', 'Доступный из сети город со свободным местом для жетона'], location(token.method(:place_token)))
    end
    dividend_thresholds(dividend) if dividend
    if standard?(dividend, :share_price_change, Engine::Step::Dividend)
      add('payout-price', ['One move right for a positive payout', 'При положительной выплате один шаг вправо'], location(dividend.method(:share_price_change)))
      add('withhold-price', ['One move left for zero payout', 'При нулевой выплате один шаг влево'], location(dividend.method(:share_price_change)))
    end
    if standard?(dividend, :dividend_types, Engine::Step::Dividend)
      types = dividend.dividend_types
      if types.sort == %i[payout withhold]
        add('half-pay', ['Full payout or withhold', 'Полная выплата или удержание'], location(dividend.method(:dividend_types)))
      elsif types.include?(:half)
        add('half-pay', ['Half payout is available', 'Полувыплата доступна'], location(dividend.method(:dividend_types)))
      end
    end
    if train && standard?(@game, :must_buy_train?, BASE)
      texts = { route: ['If it has a qualifying route', 'Если есть подходящий маршрут'], always: ['Yes', 'Да'], never: ['No', 'Нет'] }
      add('train', texts[@klass::MUST_BUY_TRAIN], reference(:MUST_BUY_TRAIN))
    end
  end
end

if $PROGRAM_NAME == __FILE__
  root = File.expand_path('../..', __dir__)
  references = {}
  games = Engine::GAME_METAS.sort_by(&:title).to_h do |meta|
    answers = ClubRulesCatalog.new(meta).build.transform_values do |record|
      references[record] ||= references.size
    end
    [meta.title, answers]
  end
  game_lines = games.map { |title, rows| "#{JSON.generate(title)}:#{JSON.generate(rows)}" }
  entry_lines = references.keys.map { |entry| JSON.generate(entry) }
  json = %({"games":{\n#{game_lines.join(",\n")}\n},"entries":[\n#{entry_lines.join(",\n")}\n]}\n)
  File.write(File.join(root, 'public/rules-data/club.json'), json)
end
