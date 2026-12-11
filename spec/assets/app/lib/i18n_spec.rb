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

  it 'scopes browser preferences to the signed-in player' do
    expect(described_class.storage_key('id' => 3)).not_to eq(described_class.storage_key('id' => 5))
    expect(described_class.storage_key(nil)).not_to eq(described_class.storage_key('id' => 3))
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
end
