# frozen_string_literal: true

require 'spec_helper'
require 'lib/settings'
require 'view/create_game'

describe View::CreateGame do
  it 'marks the catalog display names of games with a Russian dictionary in either interface language' do
    %w[en ru].each do |language|
      form = described_class.new(nil, {})
      allow(form).to receive(:store).and_return({ ui_language: language })
      rows = form.game_rows_data
      translated = rows.select { |row| row['title'].end_with?(' (RU)') }
      expect(translated.map { |row| row['meta'].title }).to match_array(Lib::I18n::GAME_DICTIONARIES.keys)

      rows.each do |row|
        title = row['meta'].display_title
        expect(row['title'].delete_suffix(' (RU)')).to eq(title)
      end
    end
  end
end
