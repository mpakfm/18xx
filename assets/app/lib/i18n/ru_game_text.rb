# frozen_string_literal: true

module Lib
  module I18n
    # Look up static card text and labels within the current title.
    class RuGameText
      COMMON = {
        'Can Buy Companies' => 'Покупка приваток',
        'All corporations can buy companies from players' => 'Все железнодорожные компании могут покупать приватки у игроков.',
        'Companies Close' => 'Закрытие приваток',
        'All companies unless otherwise noted are discarded from the game' => 'Закрываются все приватки, для которых не указано исключение.',
      }.freeze

      def initialize(cards: {}, labels: {})
        @cards = cards.freeze
        @labels = labels.freeze
      end

      def description(company)
        text = @cards[company.id]
        return unless text

        selected = company.desc.to_s[/The random corporation in this game is (.+?)\.\z/, 1]
        selected ? "#{text} В этой партии выбрана #{selected}." : text
      end

      def label(text)
        @labels[text] || COMMON[text]
      end
    end
  end
end
