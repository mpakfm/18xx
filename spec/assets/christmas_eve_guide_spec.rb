# frozen_string_literal: true

require 'spec_helper'

describe Engine::Game::G18ChristmasEve::Game do
  %w[en ru].each do |language|
    context "with the #{language} guide" do
      let(:directory) { File.expand_path('../../public/guides/18-christmas-eve', __dir__) }
      let(:page) { File.read(File.join(directory, "#{language}.html")) }

      it 'links the two editions, shared assets and table of contents' do
        other = language == 'en' ? 'ru' : 'en'
        expect(page).to include(%(<html lang="#{language}">), %(href="#{other}.html"))
        page.scan(/(?:href|src)="([^"]+)"/).flatten.each do |url|
          next if url.start_with?('/', 'https://')

          if url.start_with?('#')
            expect(page).to include(%(id="#{url.delete_prefix('#')}"))
          else
            expect(File).to exist(File.join(directory, url))
          end
        end
      end

      it 'quotes the train roster and the four-player opening budget' do
        described_class::TRAINS.each do |train|
          stock = train[:num] == 'unlimited' ? '∞' : train[:num]
          expect(page).to include(%(<th scope="row">#{train[:name]}</th><td>$#{train[:price]}</td><td>#{stock}</td>))
        end
        cash = described_class::STARTING_CASH.fetch(4)
        described_class::MARKET.flatten.grep(/p\z/).map(&:to_i).each do |par|
          cells = [par, 6 * par, cash - (6 * par), 10 * par].map { |n| "$#{n}" }
          expect(page).to include(%(<th scope="row">#{cells.first}</th>) + cells.drop(1).map { |n| "<td>#{n}</td>" }.join)
        end
      end
    end
  end

  context '18ChristmasEve_game_end_final_phase' do
    it 'reproduces the tie in the guide after the B&O gift' do
      game = fixture_at_action(213)
      railroad = game.corporation_by_id('B&O')
      expect(railroad.cash).to eq(0)
      expect(railroad.owner.name).to eq('Player 2')
      expect(game.players.to_h { |p| [p.name, p.percent_of(railroad)] })
        .to eq('Player 1' => 10, 'Player 2' => 20, 'Player 3' => 10, 'Player 4' => 20)
    end
  end
end
