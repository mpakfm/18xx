# frozen_string_literal: true

require 'spec_helper'

describe Engine::Game::G1887::Step::SpecialTrack do
  let(:game) { Engine::Game::G1887::Game.new(%w[A B C D], seed: 929_355_384) }
  let(:minor) { game.corporation_by_id('12') }
  let(:private_company) { game.company_by_id('P12') }

  def lay(entity, hex, name, rotation)
    tile = game.tiles.find { |t| t.name == name }
    action = Engine::Action::LayTile.new(entity, hex: game.hex_by_id(hex), tile: tile, rotation: rotation)
    game.process_action(action).maybe_raise!
  end

  before do
    game.par_corporation(minor, game.stock_market.par_prices.find { |p| p.price == 50 })
    game.share_pool.buy_shares(game.players.first, minor.shares.first.to_bundle)
    minor.companies << private_company
    private_company.owner = minor
    game.instance_variable_set(:@round, game.operating_round(1))
    game.round.setup
    game.process_action(Engine::Action::Pass.new(minor)).maybe_raise! until game.round.active_step.is_a?(Engine::Game::G1887::Step::Track)
  end

  it 'joins Seattle to Bellevue for free, then allows the regular tile lay' do
    cash = minor.cash
    expect(game.round.actions_for(private_company)).to include('lay_tile')
    lay(private_company, 'G13', 'WA26', 0)
    expect(game.round.active_step.current_actions).to eq(['lay_tile'])
    expect(game.round.active_step.available_hex(private_company, game.hex_by_id('F12'))).to be_nil
    expect(game.round.actions_for(minor)).not_to include('lay_tile')
    lay(private_company, 'F14', 'WA42', 2)
    expect(minor.cash).to eq(cash)
    expect(game.round.num_laid_track).to be_zero
    expect(private_company.all_abilities).to be_empty
    expect(game.graph.connected_nodes(minor)).to have_key(game.hex_by_id('F14').tile.cities.first)
    lay(minor, 'F12', '8', 5)
    expect(game.round.num_laid_track).to eq(1)
  end

  it 'rejects a second tile facing away from the first' do
    lay(private_company, 'G13', 'WA26', 0)
    expect { lay(private_company, 'F14', 'WA42', 0) }.to raise_error(Engine::GameError, /water border/)
  end
end
