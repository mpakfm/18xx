# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    class Ru18ArdennesText < RuGameText
      def description(company)
        if %w[BY N E NL BE P].include?(company.id)
          return "Победитель торгов получает право открыть #{company.name} [#{company.id}]. Открытие железнодорожной компании должно быть первым действием этого игрока в фондовом раунде."
        end

        super
      end
    end

    Ru18Ardennes = Ru18ArdennesText.new(
      cards: {
        'GL' => 'В начале каждого операционного раунда владелец Guillaume-Luxembourg получает 25 F. Дорога считается одной акцией стоимостью 100 F. В фондовом раунде её можно продать на открытый рынок. Там её может купить любой игрок, кроме того, кто продал её в том же раунде.',
      },
      labels: {
        'Issue Shares' => 'Выпустить акции',
        'Skip (Issue Shares)' => 'Пропустить выпуск акций',
        'Keep or decline fort tokens' => 'Выберите, сколько жетонов фортов оставить',
        'Collect fort tokens' => 'Получить жетоны фортов',
        'Do not collect any fort tokens' => 'Отказаться от всех жетонов фортов',
        'Decline tokens from minor' => 'Отказаться от станций минорки',
        'Discard trains from minor' => 'Сбросить поезда минорки',
        'Convert to a 10-share company' => 'Преобразовать в компанию с десятью акциями',
        'Buy shares' => 'Купить акции',
        'Done (buy shares)' => 'Завершить покупку акций',
      },
    )
  end
end
