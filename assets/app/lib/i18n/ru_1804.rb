# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1804 = RuGameText.new(
      cards: {
      },
      labels: {
        'Interplayer Company Buy' => 'Продажа приваток между игроками',
        'Companies can be bought between players after first stock round' => 'После первого фондового раунда игроки могут покупать приватки друг у друга.',
      },
    )
  end
end
