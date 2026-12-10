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
end
