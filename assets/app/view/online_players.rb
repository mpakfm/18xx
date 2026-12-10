# frozen_string_literal: true

require 'lib/i18n'

module View
  class OnlinePlayers < Snabberb::Component
    include Lib::I18n

    needs :online_players, default: nil, store: true

    def render
      players = if @online_players.nil?
                  h(:span, t('Checking…'))
                elsif @online_players == :unavailable
                  h(:span, t('Temporarily unavailable'))
                elsif @online_players.empty?
                  h(:span, t('Nobody online'))
                else
                  h('ul.online_players__names', @online_players.map { |player| player_name(player) })
                end

      h('section#online_players', [
        h(:strong, t('Players online')),
        players,
      ])
    end

    def player_name(player)
      children = []
      if player['playing']
        label = t('Playing a live game')
        children << h('span.online_players__live', { attrs: { role: 'img', 'aria-label': label, title: label } }, '🚂')
      end
      children << player['name']
      h(:li, { key: player['name'] }, children)
    end
  end
end
