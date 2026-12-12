# frozen_string_literal: true

require 'spec_helper'

describe Engine::Game::G1887::Game do
  subject(:game) { described_class.new(%w[A B C], seed: 929_355_384) }

  before do
    while game.round.is_a?(Engine::Game::G1887::Round::IndustryAuction)
      game.process_action(Engine::Action::Pass.new(game.current_entity)).maybe_raise!
    end
  end

  def bid(company, price)
    game.process_action(Engine::Action::Bid.new(game.current_entity, company: company, price: price)).maybe_raise!
  end

  { bidbox_privates: 20, bidbox_minors: 100, bidbox_concessions: 100 }.each do |box, opening|
    context "when bidding on #{box}" do
      let(:company) { game.public_send(box).first }
      let(:step) { game.round.active_step }

      it 'offers the opening price and accepts a bid at that price' do
        expect(step.can_bid_company?(game.current_entity, company)).to be(true)
        expect(step.min_bid(company)).to eq(opening)
        expect(step.min_increment).to eq(20)
        bid(company, opening)
        expect(step.min_bid(company)).to eq(opening + 20)
      end

      [20, 40].each do |increase|
        it "accepts a raise of $#{increase}" do
          bid(company, opening)
          bid(company, opening + increase)
          expect(step.bids[company].last.price).to eq(opening + increase)
        end
      end

      [-20, 5].each do |offset|
        it "rejects an opening price of $#{opening + offset}" do
          expect { bid(company, opening + offset) }.to raise_error(Engine::GameError, /Minimum bid|multiple/)
        end
      end

      [5, 25].each do |increase|
        it "rejects a raise of $#{increase}" do
          bid(company, opening)
          expect { bid(company, opening + increase) }.to raise_error(Engine::GameError, /Minimum bid|multiple/)
        end
      end
    end
  end
end
