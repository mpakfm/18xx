# frozen_string_literal: true

require 'lib/i18n'

module View
  module Game
    class Help < Snabberb::Component
      include Lib::I18n
      needs :game

      def render
        help_text = @game.round.active_step&.help || ''
        return '' if help_text.empty?

        h('div', Array(help_text).map { |line| h('div', step_label(line)) })
      end
    end
  end
end
