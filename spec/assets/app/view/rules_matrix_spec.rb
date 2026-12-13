# frozen_string_literal: true

require 'spec_helper'
require 'view/rules_matrix'
require 'json'

describe View::RulesMatrix do
  let(:catalog) { Lib::RulesMatrix }
  let(:view) { described_class.new(nil, app_route: '/rules') }

  let(:data) { JSON.parse(File.read(File.expand_path('../../../../public/rules-data/club.json', __dir__))) }

  def visible_ids(search: '', games: catalog::GAMES.keys, ids: [], differences: false)
    view.instance_variable_set(:@query, search)
    view.instance_variable_set(:@columns, games)
    view.instance_variable_set(:@ids, ids)
    view.instance_variable_set(:@diff, differences)
    catalog::QUESTIONS.select { |question| view.visible?(question) }.map(&:id)
  end

  it 'provides an English and Russian answer and a rulebook reference for each applicable entry' do
    questions = catalog::QUESTIONS
    expect(questions.map(&:id).uniq.size).to eq(questions.size)
    expect(catalog::INDEX.size).to eq(16)
    expect(catalog::SECTIONS.values.uniq.size).to eq(71)
    expect(questions.size).to eq(78)
    questions.each do |question|
      expect(question.label.size).to eq(2)
      expect(catalog::TOPICS).to have_key(question.topic)
      expect(question.answers.keys - catalog::BOOKS.keys).to be_empty
      question.answers.each_value do |answer|
        expect(answer.short.size).to eq(2)
        next if answer == catalog::NOT_APPLICABLE

        expect(answer.detail.size).to eq(2)
        expect(answer.short + answer.detail).not_to include('')
        expect(answer.page).to be_positive
        expect(answer.section).not_to be_empty
      end
    end
  end

  it 'finds questions in both languages and keeps supply separate from permitted uses' do
    expect(visible_ids(search: 'рабочий посёлок')).to eq(%w[p27-supply p27-uses])
    expect(visible_ids(search: 'Company Town')).to eq(%w[p27-supply p27-uses])
    expect(visible_ids(search: 'полувыплата')).to eq(['half-pay'])
    answers = catalog::QUESTIONS.select { |q| q.id.match?(/\Ap2[67]-/) }.map { |q| q.answers['18USA'].value }
    expect(answers).to eq([3, 3, 3, 1])
  end

  it 'names float in both languages and finds the common Russian spellings' do
    question = catalog::QUESTIONS.find { |q| q.id == 'float' }
    expect(question.label.first).to match(/\bfloat\b/i)
    expect(question.label.last).to include('флоат', 'float')
    %w[float floating флоат флоата флотация запуск].each do |word|
      expect(visible_ids(search: word)).to include('float')
    end
  end

  it 'includes each club catalog entry and points every recorded result to the corresponding source' do
    expect(data.fetch('games').keys).to match_array(Engine::GAME_META_BY_TITLE.keys)
    ids = catalog::QUESTIONS.map(&:id)
    sources = []
    data.fetch('games').each_value do |rows|
      expect(rows.keys - ids).to be_empty
      rows.values.uniq.each { |i| expect(i).to be_between(0, data['entries'].size - 1) }
    end
    data['entries'].each do |short, reference, detail|
      expect(short.size).to eq(2)
      expect(short).to all(be_a(String))
      expect(detail&.size || 2).to eq(2)
      expect(reference).to match(%r{\A(?:lib/engine|assets/app)/.+[.]rb#L\d+\z})
      sources << reference.split('#').first
    end
    root = File.expand_path('../../../..', __dir__)
    expect(sources.uniq.reject { |path| File.exist?(File.join(root, path)) }).to be_empty
  end

  it 'keeps one sample setup, a whole printed edition and an unknown rule distinguishable' do
    view.instance_variable_set(:@rules_catalog, data)
    lookup = ->(id, game) { view.answer_for(catalog::QUESTIONS.find { |q| q.id == id }, game) }
    expect(lookup.call('float', '1862').short.last).to include('50%')
    expect(lookup.call('float', '1822PNW').detail.last).to include('С фазы 5')
    expect(lookup.call('train-roster', '1830').detail.first).to include('D × ∞')
    expect(lookup.call('p27-uses', '1862')).to eq(catalog::NOT_APPLICABLE)
    expect(lookup.call('capital', '18ZOO')).to eq(catalog::UNVERIFIED)
    expect(lookup.call('town-stops', '18USA').short.last).to include('P26 — нет')
    expect(data['games'].keys).to all(satisfy { |game| lookup.call('float', game) != catalog::UNVERIFIED })
  end

  it 'compares only selected games and retains conditional differences' do
    expect(visible_ids(games: %w[1830 1846], ids: %w[short score], differences: true)).to be_empty
    expect(visible_ids(games: %w[1846 18USA], ids: %w[short half-pay score], differences: true)).to eq(%w[short half-pay])
    expect(visible_ids(games: ['1830'], ids: ['score'], differences: true)).to eq(['score'])
  end
end
