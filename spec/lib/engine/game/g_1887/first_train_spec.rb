# frozen_string_literal: true

require 'spec_helper'

describe Engine::Game::G1887::Game do
  subject(:game) { described_class.new(%w[A B C], seed: 929_355_384) }

  let(:company) { game.bidbox_minors.first }
  let(:minor) { game.find_corporation(company) }

  def pass
    game.process_action(Engine::Action::Pass.new(game.current_entity)).maybe_raise!
  end

  before do
    pass while game.round.is_a?(Engine::Game::G1887::Round::IndustryAuction)
    game.process_action(Engine::Action::Bid.new(game.current_entity, company: company, price: 100)).maybe_raise!
    pass while game.round.stock?
  end

  it 'allows a railroad minor to lay track before it has to buy its first train' do
    expect(game.current_entity).to eq(minor)
    pending 'OR02: the 1822 housekeeping step currently offers an L before track'
    expect(game.round.actions_for(minor)).to include('lay_tile')
    expect(game.round.actions_for(minor)).not_to include('buy_train')
  end

  context 'with an L already owned by the active minor' do
    let(:local_train) { game.depot.upcoming.first }
    let(:offer) { game.discountable_trains_for(minor).find { |owned, *| owned == local_train } }

    before do
      game.buy_train(minor, local_train, local_train.price)
    end

    it 'offers an upgrade to the printed 2D variant' do
      pending 'TR02: the inherited upgrade names the 1822 variant'
      expect(offer[2]).to eq('2D')
    end

    it 'opens phase 2, two ORs per set and concession conversion on the first owned L upgrade' do
      # Isolate the phase trigger from when the upgrade is offered and its unresolved price.
      price = offer.last
      game.bank.spend(price, minor)
      step = game.round.steps.find { |s| s.is_a?(Engine::Game::G1887::Step::BuyTrain) }
      action = Engine::Action::BuyTrain.new(minor, train: local_train, exchange: local_train, variant: '2D', price: price)
      step.process_buy_train(action)
      expect(local_train.name).to eq('2D')
      pending 'TR02: upgrading an owned L currently leaves phase 1 active'
      aggregate_failures do
        expect(game.phase.name).to eq('2')
        expect(game.phase.operating_rounds).to eq(2)
        expect(game.phase.status).to include('can_convert_concessions')
      end
    end
  end
end
