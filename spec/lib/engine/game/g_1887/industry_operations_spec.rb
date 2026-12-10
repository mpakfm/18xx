# frozen_string_literal: true

require 'spec_helper'

describe Engine::Game::G1887::Game do
  subject(:game) { described_class.new(%w[A B C D], seed: 929_355_384) }

  def act(action)
    game.process_action(action).maybe_raise!
  end

  def pass
    act(Engine::Action::Pass.new(game.current_entity))
  end

  it 'operates tokenless industries in order, then builds track from a mill on its next turn' do
    until game.round.operating?
      step = game.round.active_step
      if step.is_a?(Engine::Game::G1887::Step::IndustryAuction) &&
          %w[I16 I8 I1].include?(step.available.first.id) && step.min_bid(step.available.first) == 60
        act(Engine::Action::Bid.new(game.current_entity, company: step.available.first, price: 60))
      else
        pass
      end
    end

    # Direct connection to Olympic N.P., no city, direct connection to Kalama.
    [['16', 30, 25, 15], ['8', 20, 20, 20], ['1', 40, 30, 30]].each do |id, revenue, cash, owner_gain|
      minor = game.current_entity
      expect(minor.id).to eq(id)
      owner = minor.owner
      starting_cash = owner.cash
      expect(game.round.active_step.actions(minor)).to eq(['choose'])
      act(Engine::Action::Choose.new(minor, choice: 'upgrade'))
      expect(game.hex_by_id(minor.coordinates).tile.color).to eq(:yellow)
      expect(minor.operating_history.values.last.revenue).to eq(revenue)
      expect(minor.share_price.price).to eq(35)
      expect(minor.cash).to eq(cash)
      expect(owner.cash - starting_cash).to eq(owner_gain)
    end

    pass until game.round.operating? && game.current_entity.id == '8'
    mill = game.current_entity
    hex = game.hex_by_id('C5')
    step = game.round.active_step
    expect(step.available_hex(mill, hex)).to be_truthy
    expect(step.available_hex(mill, game.hex_by_id('B6'))).to be_nil
    tile = step.potential_tiles(mill, hex).find { |t| t.name == 'WA32' }
    rotation = step.legal_tile_rotations(mill, hex, tile).find do |r|
      tile.rotate!(r)
      tile.exits.include?(4) && !tile.exits.include?(1)
    end
    expect(rotation).not_to be_nil
    owner_cash = mill.owner.cash
    act(Engine::Action::LayTile.new(mill, hex: hex, tile: tile, rotation: rotation))
    expect(mill.operating_history.values.last.revenue).to eq(40)
    expect(mill.owner.cash - owner_cash).to eq(30)
  end
end
