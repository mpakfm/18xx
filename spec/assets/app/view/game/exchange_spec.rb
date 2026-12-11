# frozen_string_literal: true

require 'spec_helper'
require 'view/game/exchange'
require 'view/game/button/buy_share'

describe View::Game::Exchange do
  let(:game) { Engine::Game.load('public/fixtures/1830/1830_game_end_bank.json', at_action: 192) }
  let(:company) { game.company_by_id('MH') }
  let(:nyc) { game.corporation_by_id('NYC') }
  let(:component) { described_class.new(nil, game: game, selected_company: company) }

  it 'shows both share sources and submits the actual market certificate in Russian' do
    share = nyc.shares.find { |s| !s.president }
    game.share_pool.transfer_shares(share.to_bundle, game.share_pool)
    nodes = []
    allow(component).to receive(:russian?).and_return(true)
    allow(component).to receive(:h) do |*args|
      nodes << args
      args
    end
    allow(component).to receive(:process_action) { |action| game.process_action(action).maybe_raise! }
    allow(component).to receive(:store).with(:selected_company, nil, skip: true)

    component.render
    buttons = nodes.select { |tag, _, _| tag == 'button.small' }
    expect(buttons.map(&:last)).to eq(['Акция NYC 10% (IPO)', 'Акция NYC 10% (Рынок)'])
    buttons.last[1][:on][:click].call
    expect(game.actions.last.entity).to eq(company)
    expect(game.actions.last.bundle.shares).to eq([share])
    expect(company).to be_closed
  end

  it 'keeps percentages and preferred shares on the stock panel in both languages' do
    share = nyc.shares.first
    button = View::Game::Button::BuyShare.new(nil, game: game, entity: company, share: share, source: 'IPO',
                                                  percentages_available: 2, partial_percent: 10)
    allow(share).to receive(:preferred).and_return(true)
    allow(button).to receive(:h) { |_tag, _props, text| text }
    allow(button).to receive(:russian?).and_return(false)
    expect(button.render).to eq('Buy 10% of 20% IPO Preferred Share')
    allow(button).to receive(:russian?).and_return(true)
    expect(button.render).to eq('Купить 10% из привилегированного сертификата 20% (IPO)')
  end

  it 'keeps the original English share label' do
    allow(component).to receive(:h) { |_tag, _props, text| text }
    allow(component).to receive(:russian?).and_return(false)
    share = nyc.shares.find { |s| !s.president }
    expect(component.render_exchange(share, 'IPO')).to eq('NYC IPO share')
  end
end
