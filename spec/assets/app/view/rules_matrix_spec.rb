# frozen_string_literal: true

require 'spec_helper'
require 'view/rules_matrix'

describe View::RulesMatrix do
  let(:catalog) { Lib::RulesMatrix }
  let(:view) { described_class.new(nil, app_route: '/rules') }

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
    questions.each do |question|
      expect(question.label.size).to eq(2)
      expect(catalog::TOPICS).to have_key(question.topic)
      expect(question.answers.keys).to match_array(catalog::GAMES.keys)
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
    answers = catalog::QUESTIONS.select { |q| q.topic == 'privates' }.map { |q| q.answers['18USA'].value }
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

  it 'compares only selected games and retains conditional differences' do
    expect(visible_ids(games: %w[1830 1846], ids: %w[short score], differences: true)).to be_empty
    expect(visible_ids(games: %w[1846 18USA], ids: %w[short half-pay score], differences: true)).to eq(%w[short half-pay])
    expect(visible_ids(games: ['1830'], ids: ['score'], differences: true)).to eq(['score'])
  end
end
