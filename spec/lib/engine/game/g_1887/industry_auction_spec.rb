# frozen_string_literal: true

require 'spec_helper'

describe Engine::Game::G1887::Game do
  subject(:game) { described_class.new(%w[A B C], seed: 929_355_384) }

  let(:industries) { game.auction_industries.map { |company| game.find_corporation(company) } }
  let(:space) { game.stock_market.market.first.first }

  def pass
    game.process_action(Engine::Action::Pass.new(game.current_entity)).maybe_raise!
  end

  it 'places the six markers at $30 in auction order before any bid' do
    expect(industries.size).to eq(6)
    expect(space.price).to eq(30)
    expect(space.corporations).to eq(industries)
    expect(industries.map(&:share_price)).to all(eq(space))
    expect(industries.map(&:floated?)).to all(be_falsey)
    expect(industries.map(&:cash)).to all(eq(0))
  end

  it 'opens at $60 and accepts a $5 raise' do
    step = game.round.active_step
    company = game.auction_industries.first
    expect(step.min_bid(company)).to eq(60)
    expect(step.min_increment).to eq(5)
    [60, 65].each do |price|
      game.process_action(Engine::Action::Bid.new(game.current_entity, company: company, price: price)).maybe_raise!
    end
    expect(step.min_bid(company)).to eq(70)
  end

  [55, 61].each do |price|
    it "rejects an opening industry bid of $#{price}" do
      bid = Engine::Action::Bid.new(game.current_entity, company: game.auction_industries.first, price: price)
      expect { game.process_action(bid).maybe_raise! }.to raise_error(Engine::GameError, /Minimum bid|multiple/)
    end
  end

  it 'floats a sold industry without moving its marker and removes an unsold marker' do
    original_order = industries.dup
    buyer = game.current_entity
    starting_cash = buyer.cash
    game.process_action(Engine::Action::Bid.new(buyer, company: game.auction_industries.first, price: 65)).maybe_raise!
    2.times { pass }

    expect(space.corporations).to eq(original_order)
    expect(industries.first.owner).to eq(buyer)
    expect(industries.first.cash).to eq(60)
    expect(buyer.cash).to eq(starting_cash - 65)

    3.times { pass }
    expect(industries[1]).to be_closed
    expect(space.corporations).to eq(original_order - [industries[1]])
    expect(game.corporations).not_to include(industries[1])
  end
end
