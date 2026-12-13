# frozen_string_literal: true

require 'spec_helper'

describe Engine::Game::G1849::Game do
  describe '1849_game_end_bank' do
    def enable_auto_pass(game)
      program = Engine::Action::ProgramSharePass.new(game.current_entity)
      game.process_action(program, add_auto_actions: true).maybe_raise!
      program
    end

    { 'treasury' => 158, 'bank pool' => 292 }.each do |source, action_id|
      it "keeps passing when the last 20% certificate in the #{source} is unaffordable" do
        game = fixture_at_action(action_id, clear_cache: true)
        program = enable_auto_pass(game)

        expect(program.auto_actions.map(&:type)).to eq(['pass'])
        expect(game.programmed_actions[program.entity]).to include(program)
      end
    end

    { 'treasury' => [215, 'RCS'], 'bank pool' => [293, 'ATA'] }.each do |source, (action_id, corporation)|
      it "stops for a purchasable 20% certificate in the #{source}" do
        game = fixture_at_action(action_id, clear_cache: true)
        program = enable_auto_pass(game)

        expect(program.auto_actions.map(&:type)).to eq(['program_disable'])
        reason = "20% double cert for #{corporation} is currently available from the #{source}"
        expect(program.auto_actions.first.reason).to eq(reason)
      end
    end
  end
end
