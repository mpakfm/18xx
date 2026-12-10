# frozen_string_literal: true

require 'spec_helper'

describe '1887 P11 Advanced Tile Lay' do
  let(:game) { Engine::Game::G1887::Game.new(%w[A B C D], seed: 929_355_384) }
  let(:minor) { game.corporation_by_id('19') }
  let(:company) { game.company_by_id('P11') }
  let(:step) { game.round.step_for(company, 'lay_tile') }
  let(:existing_rail) { true }
  let(:track_hex) { game.hex_by_id('J8') }

  def place_existing_track(hex_id, tile_name, rotation)
    hex = game.hex_by_id(hex_id)
    tile = game.tiles.find { |t| t.name == tile_name }
    tile.rotate!(rotation)
    game.update_tile_lists(tile, hex.tile)
    hex.lay(tile)
  end

  def upgrade(tile_name, rotation)
    tile = game.tiles.find { |t| t.name == tile_name }
    game.process_action(Engine::Action::LayTile.new(company, hex: track_hex, tile: tile, rotation: rotation)).maybe_raise!
  end

  before do
    place_existing_track('K7', 'WA18', 0)
    place_existing_track('J8', '9', 1) if existing_rail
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

  it 'upgrades plain track once ahead of phase, preserving the regular lay' do
    expect(game.phase.tiles).to eq([:yellow])
    expect(step.upgradeable_tiles(company, track_hex).map(&:name)).to contain_exactly('82', '83')
    upgrade('82', 1)
    expect(track_hex.tile.color).to eq(:green)
    expect(game.round.num_laid_track).to be_zero
    expect(game.round.actions_for(minor)).to include('lay_tile')
    expect(game.round.actions_for(company)).not_to include('lay_tile')
  end

  it 'excludes cities, industries, empty hexes and disconnected track' do
    place_existing_track('B4', '9', 0)
    %w[K7 I9 I7 B4].each do |coordinate|
      hex = game.hex_by_id(coordinate)
      expect(step.available_hex(company, hex)).to be_nil
      expect(step.potential_tiles(company, hex)).to be_empty
    end
  end

  it 'rejects skipping a color' do
    brown = game.tiles.find { |tile| tile.color == :brown && tile.paths.any? && tile.nodes.empty? }
    expect { upgrade(brown.name, 0) }.to raise_error(Engine::GameError, /next color/)
  end

  context 'when the regular lay goes first and the trainless minor would skip routes' do
    let(:existing_rail) { false }

    before do
      tile = game.tiles.find { |t| t.name == '9' }
      game.process_action(Engine::Action::LayTile.new(minor, hex: track_hex, tile: tile, rotation: 1)).maybe_raise!
    end

    it 'can upgrade the yellow track just laid by its owner' do
      expect(game.round.num_laid_track).to eq(1)
      upgrade('83', 4)
      expect(track_hex.tile.color).to eq(:green)
      expect(game.round.num_laid_track).to eq(1)
    end

    it 'can save the extra upgrade and advance to trains' do
      action = Engine::Action::Choose.new(minor, choice: 'finish_track')
      game.process_action(action).maybe_raise!
      expect(game.round.active_step).to be_a(Engine::Game::G1887::Step::BuyTrain)
      expect(company.all_abilities.first.count).to eq(1)
    end
  end

  it 'rejects a rotation that removes existing track' do
    expect { upgrade('82', 0) }.to raise_error(Engine::GameError, /rotated/)
  end
end
