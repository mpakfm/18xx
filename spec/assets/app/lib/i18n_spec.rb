# frozen_string_literal: true

require 'spec_helper'
require 'lib/i18n'

describe Lib::I18n do
  let(:view) do
    Class.new do
      include Lib::I18n
      attr_accessor :game
      attr_reader :store

      def initialize
        @store = { ui_language: 'ru' }
      end
    end.new
  end

  it 'interpolates display values without translating a player name' do
    expect(view.t('Profile (%{name})', name: 'Cash')).to eq('Профиль (Cash)')
    expect(view.t('New English label')).to eq('New English label')
    view.store[:ui_language] = 'en'
    expect(view.t('Profile (%{name})', name: 'Cash')).to eq('Profile (Cash)')
  end

  it 'localizes operating decisions and keeps railway and player data in dynamic prompts' do
    expect(view.step_label('Run Connection Route')).to eq('Провести рейс по маршруту соединения')
    expect(view.step_label('Payoff loans (Player cash: $45)')).to include('$45')
    expect(view.step_label("Replace Foreign Investor XA token with ABC token?\n")).to include('XA', 'ABC')
    view.store[:ui_language] = 'en'
    expect(view.step_label('Run Connection Route')).to eq('Run Connection Route')
  end

  it 'resolves translated cards from the selected scenario and uses its printed location' do
    expect(view.game_dictionary('18NY 1st Edition')).to eq(view.game_dictionary('18NY'))
    nrs = Engine.game_by_title('1822NRS').new(%w[A B C D], id: '1', seed: 1)
    expect(view.game_dictionary('1822NRS').description(nrs.company_by_id('M15'))).to include('Домашняя станция', 'N29')
    cert = Engine::Company.new(sym: 'E&H_1', name: 'E&H', value: 0, desc: 'Certificate for 10% of Ely & Huntingdon.')
    expect(view.game_dictionary('1862 Solo').description(cert)).to eq('Сертификат на 10% акций Ely & Huntingdon.')
  end

  it 'recognizes unavailable 1858 charters after the random setup' do
    source = 'P3. Home hexes are H11 and H13. Cannot be purchased in this game.'
    card = Engine::Company.new(sym: 'M&A', name: 'Madrid', value: 0, desc: source)
    view.game = Engine.game_by_title('1858').allocate
    expect(view.company_description(card)).to eq('P3. Домашние гексы — H11 и H13. В этой партии купить дорогу нельзя.')
    view.store[:ui_language] = 'en'
    expect(view.company_description(card)).to eq(source)
  end

  it 'scopes browser preferences to the signed-in player' do
    expect(described_class.storage_key('id' => 3)).not_to eq(described_class.storage_key('id' => 5))
    expect(described_class.storage_key(nil)).not_to eq(described_class.storage_key('id' => 3))
  end

  it 'translates every 1817 private and Volatility card and all four game options' do
    game = Engine::Game::G1817::Game
    view.game = game.allocate
    (game::COMPANIES + game::VOLATILITY_COMPANIES).each do |data|
      card = Engine::Company.new(**data)
      expect(view.company_description(card)).to match(/[а-яё]/i)
      expect(card.desc).to eq(data[:desc])
    end
    game::OPTIONAL_RULES.each do |rule|
      expect(view.step_label(rule[:short_name])).to match(/[а-яё]/i)
      expect(view.step_label(rule[:desc])).to match(/[а-яё]/i)
    end
  end

  it 'uses the North American map for the 1817NA mill and bridges' do
    view.game = Engine::Game::G1817NA::Game.allocate
    cards = Engine::Game::G1817NA::Game::COMPANIES.to_h do |data|
      [data[:sym], view.company_description(Engine::Company.new(**data))]
    end
    expect(cards.values).to all(match(/[а-яё]/i))
    expect(cards.fetch('DTC')).to include('Denver (F14)')
    expect(cards.fetch('UBC')).to include('Winnipeg', 'New Orleans')
  end

  it 'covers the 1817WO map, including the exception for ocean mines' do
    view.game = Engine::Game::G1817WO::Game.allocate
    cards = Engine::Game::G1817WO::Game::COMPANIES.to_h do |data|
      [data[:sym], view.company_description(Engine::Company.new(**data))]
    end
    expect(cards.values).to all(match(/[а-яё]/i))
    expect(cards.fetch('OBC')).to include('Mare Nostrum', 'Dynasties')
    expect(cards.fetch('CM')).to include('C8')
    expect(view.step_label('Nieuw Zealand opens for new IPOs')).to include('Nieuw Zeeland (L9)')
  end

  it 'translates every base and 1822+ card and preserves pounds and named map locations' do
    game = Engine::Game::G1822::Game
    view.game = game.allocate
    cards = game::COMPANIES.to_h do |data|
      [data[:sym], view.company_description(Engine::Company.new(**data))]
    end
    expect(cards.values).to all(match(/[а-яё]/i))
    expect(cards.fetch('M14')).to include('M38 (London)', '£20')
    expect(cards.fetch('C1')).to include('10%', 'Manchester')
    expect(view.step_label('Receive 1 share and pay £20 to LNWR')).to include('одну акцию', '£20', 'LNWR')
    (game::STATUS_TEXT.values + game::EVENTS_TEXT.values).flatten.each do |label|
      expect(view.step_label(label)).to match(/[а-яё]/i)
      expect(view.step_label(label)).not_to include('$')
    end
  end

  it 'keeps the FCM package and dollar capitalisation specific to 1822MX' do
    game = Engine::Game::G1822MX::Game
    view.game = game.allocate
    cards = game::COMPANIES.to_h { |c| [c[:sym], view.company_description(Engine::Company.new(**c))] }
    expect(cards.values).to all(match(/[а-яё]/i))
    expect(cards.fetch('C1')).to include('M18', '$200')
    expect(cards.fetch('P3')).to include('3/2P', 'округлите вверх')
    expect(view.step_label('Minors receive £100 in capital')).to include('$100')
  end

  it 'uses the 1825 setup messages for units and preserves train lease prices' do
    game = Engine::Game::G1825::Game
    game::OPTIONAL_RULES.filter_map { |r| r[:desc] }.each do |desc|
      expect(view.step_label(desc, title: '1825')).to match(/[а-яё]/i)
    end
    options = game.meta.check_options([:r1], 3, 3)
    expect(view.step_label(options[:error], title: '1825')).to include('базовый модуль')
    expect(view.step_label('Lease 5 train from the bank (£100)', title: '1825')).to include('поезд 5', '£100')
  end

  it 'uses the citrus destinations printed on each Los Angeles edition' do
    card = Engine::Company.new(sym: 'LAC', name: 'Los Angeles Citrus', value: 80)
    expect(view.game_dictionary('18 Los Angeles').description(card)).to include('Riverside (C14)')
    expect(view.game_dictionary('18 Los Angeles 2').description(card)).to include('Irvine (F15)')
  end

  it 'has a Russian card for every private in 18USA' do
    privates = Engine::Game::G18USA::Entities::COMPANIES
    expect(Lib::I18n::Ru18USA::COMPANIES.keys).to match_array(privates.map { |private| private[:sym] })
    view.game = Engine::Game::G18USA::Game.allocate
    privates.each do |private|
      card = Engine::Company.new(**private)
      expect(view.company_description(card)).to match(/[а-яё]/i)
      expect(card.desc).to eq(private[:desc])
    end
  end

  it 'uses the 18USA map names for potential metropolises, the Great Northern route and the Denver tile' do
    game = Engine::Game::G18USA::Game
    view.game = game.allocate
    { 'P10' => %w[H22 D20 E11 H14 G3 I19], 'P17' => %w[B2 B14 B8 D20] }.each do |id, hexes|
      card = Engine::Company.new(**game::COMPANIES.find { |company| company[:sym] == id })
      expect(view.company_description(card)).to include(*game::LOCATION_NAMES.fetch_values(*hexes))
    end
    expect(view.step_label('Choose Denver track orientation')).to include(game::LOCATION_NAMES.fetch('E11'))
  end

  it 'retains the original descriptions in English and in other titles with the same private ID' do
    card = Engine::Company.new(sym: 'P1', name: 'One', value: 30, desc: 'Original card')
    view.game = Engine::Game::G1830::Game.allocate
    expect(view.company_description(card)).to eq('Original card')
    view.game = Engine::Game::G18USA::Game.allocate
    view.store[:ui_language] = 'en'
    expect(view.company_description(card)).to eq('Original card')
  end

  it 'uses the actual resource draw, available choices and interest threshold' do
    view.game = Engine::Game::G18USA::Game.allocate
    subsidy = Engine::Company.new(sym: 'S16', name: 'Resources', value: 0,
                                  desc: 'The corporation can place its choice of one of the following resources: oil, coal.')
    expect(view.company_description(subsidy)).to include('нефть, уголь')
    expect(view.company_description(subsidy)).not_to include('руда')
    expect(view.step_label('Attach Extender upgrade to 2 train')).to eq('Присоединить Extender к поезду 2')
    expect(view.step_label('Interest if 3 more loans taken')).to end_with('3')
  end

  context 'with the base 1822PNW game' do
    before { view.game = Engine::Game::G1822PNW::Game.allocate }

    it 'localizes every company and preserves its original text in English' do
      Engine::Game::G1822PNW::Entities::COMPANIES.each do |data|
        card = Engine::Company.new(**data)
        view.store[:ui_language] = 'ru'
        expect(view.company_description(card)).to match(/[а-яё]/i), card.id
        expect(view.company_display_name(card)).to match(/[а-яё]/i), card.id
        expect(card.desc).to eq(data[:desc])
        view.store[:ui_language] = 'en'
        expect(view.company_description(card)).to eq(data[:desc])
        expect(view.company_display_name(card)).to eq(data[:name])
      end
    end

    it 'keeps the original railway names and locations inside translated certificates' do
      cards = Engine::Game::G1822PNW::Entities::COMPANIES.to_h { |data| [data[:sym], Engine::Company.new(**data)] }
      expect(view.company_description(cards['M20'])).to include('Northern Pacific Railroad (NP)', 'O20 (Wallula)')
      expect(view.company_description(cards['MC'])).to include('Vancouver Regional Railway', 'O10 (Vancouver, WA)')
      expect(view.company_description(cards['P12'])).to include('$30', '$40')
      expect(view.company_description(cards['P13'])).to include('$40', '$50', '$60')
    end

    it 'preserves settlement direction, player names and share counts' do
      expect(view.step_label('Cash receives 4 shares and pays $90')).to eq('Cash получает акции (4) и доплачивает $90')
      expect(view.step_label('Cash receives 3 shares and $10')).to eq('Cash получает акции (3) и получает $10')
      expect(view.step_label('Cash receives 2 shares')).to eq('Cash получает акции (2)')
      expect(view.step_label('Receive 1 share and pay $10 to NP')).to eq('Получить одну акцию и доплатить $10 компании NP')
    end

    it 'localizes setup before a game exists and does not apply PNW labels to other titles' do
      view.game = nil
      expect(view.step_label('Remove two L/2 trains', title: '1822PNW')).to eq('Убрать два поезда L/2')
      expect(view.step_label('Remove two L/2 trains', title: '1822')).to eq('Remove two L/2 trains')
      view.store[:ui_language] = 'en'
      expect(view.step_label('Remove two L/2 trains', title: '1822PNW')).to eq('Remove two L/2 trains')
    end

    it 'preserves route values and the order of the P21 card stack choices' do
      route = 'G13-F14 (+$30 Mill)  (-$10 Portage) '
      expect(view.step_label(route)).to eq('G13-F14 (+$30 бумажная фабрика)  (-$10 плата за переправу) ')
      expect(view.step_label('M14-Top')).to eq('M14 — наверх стопки')
      expect(view.step_label('M14-Bottom')).to eq('M14 — вниз стопки')
    end
  end

  context 'with the base 1862 game' do
    let(:game) { Engine::Game::G1862::Game.new(%w[A B C], seed: 1) }

    before { view.game = game }

    it 'localizes obligations for all possible railways, including ones removed during setup' do
      cards = game.init_companies(game.players)
      expect(cards.map(&:id)).to match_array(game.class::CORPORATIONS.map { |corp| corp[:sym] })
      cards.each do |card|
        name = game.class::CORPORATIONS.find { |corp| corp[:sym] == card.id }[:name]
        expect(view.company_display_name(card)).to eq("Обязательство по #{card.id}")
        expect(view.company_description(card)).to eq("Парламентское обязательство по запуску #{name}.")
        expect(card.name).to eq("#{card.id} Obligation")
        expect(card.desc).to eq("Parliamentary Obligation for #{name}")
      end
    end

    it 'labels the real sale and redemption choices without changing their action keys' do
      view.game = Engine::Game.load('public/fixtures/1862/46925.json', at_action: 267)
      choices = view.game.active_step.choices
      expect(choices.transform_values { |v| view.step_label(v) }).to eq(
        sell: 'Продать опционную акцию 10% EUR за £75',
        redeem: 'Выкупить опционную акцию 10% EUR за £75'
      )
      view.store[:ui_language] = 'en'
      expect(view.step_label(choices[:redeem])).to eq('Redeem (buy) EUR 10% option share for £75')
    end

    it 'distinguishes the director’s option and keeps the company name and price intact' do
      expect(view.step_label("Sell N&E option share (Director's certificate) for £120"))
        .to eq('Продать опцион на сертификат президента N&E за £120')
      expect(view.step_label("Redeem (buy) N&E option share (Director's certificate) for £67"))
        .to eq('Выкупить опцион на сертификат президента N&E за £67')
    end

    it 'localizes every setup option, both parts of each phase status and the LNER event' do
      meta = Engine::Game::G1862::Meta
      labels = meta::OPTIONAL_RULES.flat_map { |rule| rule.values_at(:short_name, :desc) }
      labels += game.class::PHASES.flat_map { |phase| Array(phase[:status]) }.uniq.flat_map { |s| game.class::STATUS_TEXT.fetch(s) }
      labels += game.class::EVENTS_TEXT.fetch('lner_trigger')
      labels.each { |label| expect(view.step_label(label, title: '1862')).to match(/[а-яё]/i), label }
      view.game = nil
      expect(view.step_label('Short Length', title: '1862')).to eq('Короткая партия')
      expect(view.step_label('Short Length', title: '1830')).to eq('Short Length')
    end

    it 'shows the final operating round for each 1862 end condition' do
      expect(view.step_label('Bank Broken : Game Ends at conclusion of OR 5.3')).to include('банке', '5.3')
      expect(view.step_label('Company hit max stock value : Game Ends at conclusion of this OR (6.2)')).to include('Курс', '6.2')
      expect(view.step_label(' : Game Ends at conclusion of OR 6.3')).to include('LNER', '6.3')
    end

    it 'shows every permit and preserves train names and locations in route errors' do
      expect(view.step_label('Permits: local,freight,express')).to eq('Разрешения на поезда: местные, грузовые, экспрессы')
      expect(view.step_label('Route cannot reuse track on F11')).to include('F11')
      expect(view.step_label('7 is too many hexes for a 5F* train')).to include('7', '5F*')
      expect(view.step_label('G Hudson Manoeuvre')).to eq('Манёвр Джорджа Хадсона')
    end
  end

  context 'with the base 1830 game' do
    let(:game) { Engine::Game::G1830::Game.new(%w[A B C], seed: 1) }

    before { view.game = game }

    it 'covers every private and preserves its map references, name and original English description' do
      game.companies.each do |card|
        view.store[:ui_language] = 'ru'
        description = view.company_description(card)
        expect(description).to match(/[а-яё]/i)
        card.all_abilities.select { |a| a.type == :blocks_hexes }.each do |ability|
          expect(description).to include(*ability.hexes.map(&:id))
        end
        expect(view.company_display_name(card)).to eq(card.name)
        view.store[:ui_language] = 'en'
        expect(view.company_description(card)).to eq(card.desc)
      end
      view.store[:ui_language] = 'ru'
      expect(view.company_description(game.company_by_id('MH'))).to include('10%', '60%', 'IPO', 'оранжевой или коричневой')
      expect(view.company_description(game.company_by_id('DH'))).to include('$120', 'обычную укладку')
      expect(view.company_description(game.company_by_id('BO'))).to include('20%', 'первый поезд')
      view.game = Engine::Game::G1846::Game.allocate
      expect(view.company_description(game.company_by_id('MH'))).to eq(game.company_by_id('MH').desc)
    end

    it 'translates both setup options before the game exists, and the stock zones and phase changes in play' do
      view.game = nil
      game.class::OPTIONAL_RULES.each do |rule|
        rule.values_at(:short_name, :desc).each do |text|
          expect(view.step_label(text, title: '1830')).to match(/[а-яё]/i)
          expect(view.step_label(text, title: '1846')).to eq(text)
        end
      end
      view.game = game
      game.stock_market.market.flatten.compact.flat_map(&:types).uniq.each do |type|
        expect(view.step_label(game.class::MARKET_TEXT.fetch(type))).to match(/[а-яё]/i)
      end
      expect(view.step_label(game.class::STATUS_TEXT['can_buy_companies_from_other_players'].last)).to include('Со второго фондового')
      expect(view.step_label(game.class::STATUS_TEXT['can_buy_companies'].last)).to include('от половины до двух номиналов')
      expect(view.step_label(game.class::EVENTS_TEXT['close_companies'].last)).to include('первого поезда 5')
      expect(view.step_label('Bank Broken : Game Ends at conclusion of OR 8.3')).to include('8.3')
    end

    it 'keeps the name of the private seller separate from translatable text' do
      expect(view.t('Buy %{company} from %{owner}', company: 'DH', owner: 'Cash')).to eq('Купить DH у Cash')
      expect(view.t('Buy %{company} from the market', company: 'DH')).to eq('Купить DH с рынка')
      view.store[:ui_language] = 'en'
      expect(view.t('Buy %{company} from %{owner}', company: 'DH', owner: 'Cash')).to eq('Buy DH from Cash')
    end
  end

  context 'with the base 1846 game' do
    before { view.game = Engine::Game::G1846::Game.allocate }

    it 'localizes every private in both editions while preserving the original card' do
      Engine::Game::G1846::Entities::COMPANIES.each do |data|
        card = Engine::Company.new(**data)
        view.store[:ui_language] = 'ru'
        expect(view.company_description(card)).to match(/[а-яё]/i), card.id
        view.store[:ui_language] = 'en'
        expect(view.company_description(card)).to eq(data[:desc])
        expect(view.company_display_name(card)).to eq(data[:name])
      end
    end

    it 'pairs each port with its map label and coordinates on the Steamboat card' do
      game = Engine::Game::G1846::Game
      data = game::COMPANIES.find { |company| company[:sym] == 'SC' }
      text = view.company_description(Engine::Company.new(**data))
      data[:abilities].find { |ability| ability[:type] == 'assign_hexes' }[:hexes].each do |hex|
        expect(text).to include("#{game::LOCATION_NAMES.fetch(hex)} (#{hex})")
      end
      detail = game::CORPORATIONS.find { |corp| corp[:sym] == 'PRR' }[:abilities].first[:desc_detail]
      expect(view.step_label(detail)).to include("#{game::LOCATION_NAMES.fetch('E11')} (E11)")
    end

    it 'translates every numbered pass card without changing the engine choice' do
      game = Engine::Game::G1846::Game.new(%w[A B C D E], seed: 1)
      passes = game.companies.select { |company| company.id.start_with?('Pass (') }
      expect(passes.size).to eq(5)
      passes.each do |card|
        expect(view.company_display_name(card)).to eq(card.id.sub('Pass', 'Пас'))
        expect(view.company_description(card)).to include('пропустить покупку')
        expect(card.name).to eq(card.id)
      end
    end

    it 'keeps both setup options and their conflict scoped to 1846' do
      meta = Engine::Game::G1846::Meta
      view.game = nil
      meta::OPTIONAL_RULES.each do |rule|
        rule.values_at(:short_name, :desc).each { |text| expect(view.step_label(text, title: '1846')).to match(/[а-яё]/i) }
      end
      error = meta.check_options(%i[first_ed second_ed_co], 3, 5)[:error]
      expect(view.step_label(error, title: '1846')).to include('один из двух')
      expect(view.step_label(error, title: '1830')).to eq(error)
    end

    it 'preserves player names and handles both or just one remaining steamboat assignment' do
      help = 'Cash may assign Steamboat Company to a new '
      expect(view.step_label("#{help}hex and/or corporation or minor.")).to include('Cash', 'порт', 'дорогу', 'или оба')
      expect(view.step_label("#{help}hex.")).to include('Cash может выбрать другой порт')
      expect(view.step_label("#{help}corporation or minor.")).to include('Cash может выбрать другую дорогу')
      expect(view.step_label(' Currently assigned to D14 and MS.')).to eq('Текущее назначение — D14 и MS.')
    end

    it 'translates all corporation abilities, including station prices, with or without a reservation' do
      Engine::Game::G1846::Entities::CORPORATIONS.flat_map { |data| data[:abilities] || [] }.each do |ability|
        next unless ability[:description]

        [ability[:description], ability[:description].delete_prefix('Reserved '), ability[:desc_detail]].each do |text|
          label = view.step_label(text)
          expect(label).to match(/[а-яё]/i), text
          expect(label.scan(/\$\d+/)).to eq(text.scan(/\$\d+/)), text
        end
      end
    end

    it 'preserves the path, bonus order, N/M trains and stock price thresholds' do
      original = 'D6-(C5)-I1 + Boomtown + Meat-Packing + Port + E/W + Mail Contract'
      expect(view.step_label(original)).to eq('D6-(C5)-I1 + Boomtown (+$20) + мясокомбинат + порт + восток–запад + почтовый контракт')
      train = Struct.new(:name, :owner).new('3/5', Struct.new(:name).new('GT'))
      help = view.game.train_help(nil, [train], []).map { |text| view.step_label(text) }
      expect(help.first).to include('3/5', 'M остановок', 'N остановок')
      expect(help[1]).to include('N оплачиваемых остановок', 'GT')
      expect(help.last).to include('восточный', 'западный')
      view.game.price_movement_chart.drop(1).each { |row| expect(view.step_label(row.first)).to match(/[а-яё]/i) }
      view.store[:ui_language] = 'en'
      expect(view.step_label(original)).to eq(original)
    end
  end

  context 'with the base 1849 game' do
    let(:game) { Engine::Game::G1849::Game.new(%w[A B C], seed: 27939) }

    before { view.game = game }

    it 'keeps the names and descriptions of all five Sicilian privates available in English' do
      expect(game.companies.map(&:id)).to match_array(%w[SCE SIGI CNM SMS RSA])
      game.companies.each do |company|
        original = company.desc.dup
        view.store[:ui_language] = 'ru'
        expect(view.company_description(company)).to match(/[а-яё]/i)
        expect(view.company_display_name(company)).to eq(company.name)
        view.store[:ui_language] = 'en'
        expect(view.company_description(company)).to eq(original)
        expect(company.desc).to eq(original)
      end
    end

    it 'includes the actual president certificate and par instruction on RSA for different draws' do
      %w[27939 1849_game_end_bank].zip(%w[SFA RCS]).each do |fixture, corporation|
        view.game = Engine::Game.load("public/fixtures/1849/#{fixture}.json", at_action: 0)
        expect(view.company_description(view.game.company_by_id('RSA'))).to include("20% компании #{corporation}", 'номинал', '12H')
      end
    end

    it 'localizes all optional rules and explains both prerequisites for Electric Dreams' do
      view.game = nil
      meta = Engine::Game::G1849::Meta
      electric = meta::OPTIONAL_RULES.find { |rule| rule[:sym] == :electric_dreams }
      expect(view.step_label(electric.fetch(:desc), title: '1849')).to include(*game.class::LOCATION_NAMES.fetch_values('B14', 'C5', 'H12', 'M13'))
      meta::OPTIONAL_RULES.each do |rule|
        rule.values_at(:short_name, :desc).each { |text| expect(view.step_label(text, title: '1849')).to match(/[а-яё]/i) }
      end
      error = meta.check_options(%i[electric_dreams], 3, 5).fetch(:error)
      expect(view.step_label(error, title: '1849')).to include('«Облигации»', '«Покупка станций»')
      expect(view.step_label(error, title: '1846')).to eq(error)
    end

    it 'translates both lines of the events and statuses in the optional game' do
      advanced = Engine::Game::G1849::Game.new(%w[A B C], seed: 27939, optional_rules: %i[acquiring_station_tokens bonds electric_dreams])
      events = advanced.game_trains.flat_map { |train| Array(train[:events]).map { |event| event.fetch('type') } }.uniq
      statuses = advanced.class::PHASES.flat_map { |phase| Array(phase[:status]) }.uniq
      event_text = advanced.class::EVENTS_TEXT.transform_keys(&:to_s)
      status_text = advanced.class::STATUS_TEXT.transform_keys(&:to_s)
      (event_text.fetch_values(*events) + status_text.fetch_values(*statuses)).flatten.each do |text|
        expect(view.step_label(text)).to match(/[а-яё]/i), text
      end
      earthquake = advanced.class::EVENTS_TEXT.fetch(:earthquake).last
      expect(view.step_label(earthquake)).to include("#{advanced.class::LOCATION_NAMES.fetch('B14')} (B14)", 'жёлтому', 'после следующего фондового раунда')
    end

    it 'preserves the engine choices for every E-token price and the two different financial decisions' do
      step = Engine::Game::G1849::Step::BuyEToken.new(game, game.round)
      [%w[12H 1100 800], %w[16H 800 550]].each do |phase, first, later|
        allow(game.phase).to receive(:name).and_return(phase)
        [false, true].zip([first, later]).each do |sold, price|
          game.e_token_sold = sold
          choice = step.choices.first.first
          expect(view.step_label(choice)).to eq("Купить E-жетон за L.#{price}")
          expect(choice).to eq("Buy E-Token for L.#{price}")
        end
      end
      bond = Engine::Game::G1849::Step::Bond.new(game, game.round)
      expect(view.step_label(bond.take_loan_text)).to eq('Выпустить облигацию (L.500)')
      expect(view.step_label(bond.payoff_loan_text)).to eq('Погасить облигацию (L.500)')
      expect(view.step_label('Take L.500 loan')).to include('личный заём L.500', 'L.750')
      view.store[:ui_language] = 'en'
      expect(view.step_label(bond.take_loan_text)).to eq('Issue Bond (L.500)')
    end

    it 'distinguishes the possible certificate exchanges and retains company IDs and route distances' do
      choices = Engine::Game::G1849::Step::SwapChoice.new(game, game.round).choices
      expect(choices.map { |choice| view.step_label(choice) }).to eq(['Два сертификата по 10%', 'Один сертификат на 20%'])
      expect(view.step_label('IFT, AFG (cannot be started now), CTL')).to eq('IFT, AFG (пока нельзя открыть), CTL')
      expect(view.step_label('9 is too many hex edges for 8H train')).to include('9H', '8H')
    end
  end
end
