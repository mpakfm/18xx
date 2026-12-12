# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    class Ru18TexasText < RuGameText
      def description(company)
        text = super
        if (match = company.desc.to_s.match(/Purchasing player takes a president's share \((\d+%)\) of (.+?)\s+and immediately sets its par value/))
          return "Покупатель получает президентский сертификат #{match[1]} компании #{match[2]} и сразу назначает номинал."
        end
        if (railway = company.desc.to_s[/This private company comes with a 10% share of\s+(.+?)\.\z/, 1])
          return "#{text} В комплекте 10% #{railway}."
        end

        text
      end
    end

    Ru18Texas = Ru18TexasText.new(
      cards: {
        'BBBCRC' => 'Блокирует J13 до фазы 5.',
        'GRRRC' => 'В фазах 3–4 владелец как президент может на шаге строительства уложить тайл №511 в Houston (I14), даже без соединения с сетью. Это обычная укладка, рельеф оплачивается. Сразу после неё можно поставить там станцию.',
        'JG' => 'Покупатель получает президентский сертификат и назначает номинал.',
        'IGN' => 'Блокирует D13 и E12 до фазы 5. В фазах 3–4 владелец как президент может на шаге строительства дополнительно уложить в этих гексах тайлы №8 и №9. Тайлы должны соединяться друг с другом.',
        'NOPR' => 'В фазах 3–4 владелец как президент может на шаге строительства уложить тайл №511 в San Antonio (J5) без соединения с сетью. Гекс должен быть пустым или с жёлтым тайлом. Это обычная укладка. Сразу после неё можно поставить там станцию.',
      },
      labels: {
      },
    )
  end
end
