# frozen_string_literal: true

require 'lib/club_presence'

describe Lib::ClubPresence do
  let(:root) do
    Class.new do
      def store(key = nil, value = nil, skip: false)
        @state ||= {}
        key ? @state[key] = value : @state
      end
    end.new
  end
  let(:connection) { double('Connection') }
  let(:presence) do
    described_class.allocate.tap do |presence|
      presence.instance_variable_set(:@connection, connection)
      presence.instance_variable_set(:@root, root)
      allow(presence).to receive(:`).with('document.hidden').and_return(false)
    end
  end

  it 'sends a new location after an outstanding heartbeat and ignores its old roster' do
    requests = []
    allow(connection).to receive(:post) { |_path, body, &done| requests << [body, done] }
    presence.visit(7, '/')
    presence.visit(7, '/game/41#map')
    expect(requests.map(&:first)).to eq([{ game_id: nil, lobby: true }])
    requests.first.last.call('players' => [{ 'name' => 'Alice' }])
    expect(requests.last.first).to eq(game_id: 41, lobby: false)
    expect(root.store[:online_players]).to be_nil
    requests.last.last.call({})
    presence.visit(7, '/game/41#market')
    expect(requests.size).to eq(2)
    presence.visit(7, '/hotseat/41')
    expect(requests.last.first).to eq(game_id: nil, lobby: false)
  end

  it 'suspends heartbeats for hidden tabs and visitors, and clears the roster on logout' do
    allow(presence).to receive(:`).with('document.hidden').and_return(true)
    expect(connection).not_to receive(:post)
    presence.visit(7, '/')
    root.store(:online_players, [{ 'name' => 'Alice' }])
    presence.visit(nil, '/')
    expect(root.store[:online_players]).to be_nil
  end
end
