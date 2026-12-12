# frozen_string_literal: true

require 'spec_helper'

describe Engine::Game::G1887::Game do
  subject(:game) { described_class.new(%w[A B C], seed: 929_355_384) }

  def pass
    game.process_action(Engine::Action::Pass.new(game.current_entity)).maybe_raise!
  end

  [[1, 160, 50, 100], [2, 160, 50, 100], [3, 160, 80, 160], [3, 240, 100, 240]].each do |phase, bid, par, treasury|
    it "floats a minor bid at $#{bid} in phase #{phase} at $#{par} with $#{treasury} in its treasury" do
      pass while game.round.is_a?(Engine::Game::G1887::Round::IndustryAuction)
      game.phase.next! until game.phase.name == phase.to_s

      buyer = game.current_entity
      cash = buyer.cash
      bank = game.bank.cash
      company = game.bidbox_minors.first
      minor = game.find_corporation(company)
      game.process_action(Engine::Action::Bid.new(buyer, company: company, price: bid)).maybe_raise!
      expect(game.minor_float_status(company)).to include("Share Price: $#{par}", "Starting Cash: $#{treasury}")

      pass while game.round.stock?
      expect(minor.owner).to eq(buyer)
      expect(minor.par_price.price).to eq(par)
      expect(minor.cash).to eq(treasury)
      expect(buyer.cash).to eq(cash - bid)
      expect(game.bank.cash - bank).to eq(bid - treasury)
    end
  end
end
