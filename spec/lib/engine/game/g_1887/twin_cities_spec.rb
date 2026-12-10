# frozen_string_literal: true

require 'spec_helper'

describe '1887 P14 Twin Cities' do
  let(:game) { Engine::Game::G1887::Game.new(%w[A B C D], seed: 929_355_384) }
  let(:minor) { game.corporation_by_id('4') }
  let(:company) { game.company_by_id('P14') }
  let(:hex) { game.hex_by_id('C15') }
  let(:step) { game.round.steps.grep(Engine::Game::G1887::Step::SpecialTrack).first }
  let(:previous_tile) { nil }

  def lay(entity, name)
    track = game.round.step_for(entity, 'lay_tile')
    tile = track.upgradeable_tiles(entity, hex).find { |t| t.name == name }
    action = Engine::Action::LayTile.new(entity, hex: hex, tile: tile, rotation: tile.legal_rotations.first)
    game.process_action(action).maybe_raise!
  end

  before do
    if previous_tile
      tile = game.tiles.find { |t| t.name == previous_tile }
      tile.rotate!(1)
      game.update_tile_lists(tile, hex.tile)
      hex.lay(tile)
      other = game.corporation_by_id('19')
      hex.tile.cities.first.place_token(other, other.tokens.first, free: true)
    end
    home = game.hex_by_id('C11')
    city = game.tiles.find { |t| t.cities.one? && !t.label && t.color == :yellow }
    city.rotate! until city.exits.include?(0)
    game.update_tile_lists(city, home.tile)
    home.lay(city)
    game.par_corporation(minor, game.stock_market.par_prices.find { |p| p.price == 50 })
    game.share_pool.buy_shares(game.players.first, minor.shares.first.to_bundle)
    minor.companies << company
    company.owner = minor
    game.instance_variable_set(:@round, game.operating_round(1))
    game.round.setup
    until game.round.active_step.is_a?(Engine::Game::G1887::Step::Track)
      game.process_action(Engine::Action::Pass.new(minor)).maybe_raise!
    end
  end

  it 'can lay a yellow OO tile without spending the normal lay, and protects the hex for the rest of the turn' do
    expect(step.available_hex(company, game.hex_by_id('K7'))).to be_nil
    expect(step.available_hex(company, game.hex_by_id('K15'))).to be_nil
    lay(company, 'WA12')
    expect(game.round.num_laid_track).to be_zero
    expect(game.round.actions_for(minor)).to include('lay_tile')
    expect(game.round.actions_for(company)).not_to include('lay_tile')
    expect(game.round.active_step.available_hex(minor, hex)).to be_nil
    tile = game.tiles.find { |t| t.name == 'WA13' }
    action = Engine::Action::LayTile.new(minor, hex: hex, tile: tile, rotation: 0)
    expect { game.process_action(action).maybe_raise! }.to raise_error(Engine::GameError, /already built/)
  end

  it 'excludes the hex if the normal lay was used there first' do
    lay(minor, 'WA12')
    expect(step.available_hex(company, hex)).to be_nil
    expect(step.potential_tiles(company, hex)).to be_empty
  end

  context 'on a yellow OO tile from an earlier turn' do
    let(:previous_tile) { 'WA12' }

    it 'allows a green double-city upgrade in yellow phase and carries the station over' do
      expect(game.phase.tiles).to eq([:yellow])
      expect(step.upgradeable_tiles(company, hex).map(&:name)).to eq(['WA13'])
      lay(company, 'WA13')
      expect(hex.tile.color).to eq(:green)
      expect(hex.tile.cities.first).to be_tokened_by(game.corporation_by_id('19'))
      expect(game.round.num_laid_track).to be_zero
    end
  end
end
