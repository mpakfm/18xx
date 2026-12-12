# frozen_string_literal: true

require 'lib/i18n/ru_1836_jr56'

module Lib
  module I18n
    class Ru1856Text < RuGameText
      def label(text)
        super || Ru1836Jr56.label(text)
      end
    end

    Ru1856 = Ru1856Text.new(
      cards: {
        'FT' => 'Особых свойств нет.',
        'WSRC' => 'Компания-владелец может бесплатно поставить станцию в Kitchener (I12), уложить там зелёный тайл №59 или сделать и то и другое. Приватка закрывается.',
        'TCC' => 'В свой операционный ход компания-владелец может уложить тайл в H11 дополнительно к обычной укладке. Приватка остаётся открытой.',
        'GLSC' => 'В любой момент своего операционного хода компания-владелец может поставить жетон порта на гекс со значком порта. Её поездам каждый доходный пункт этого гекса приносит дополнительно $20. Установка закрывает приватку. Переносить жетон нельзя. При покупке первого поезда 6 жетон убирают.',
        'NFSBC' => 'Маршрут компании-владельца до Buffalo (P17/P19) приносит дополнительно $10. Другие компании могут купить такое право за $50.',
        'SCFTC' => 'Маршрут компании-владельца до Sarnia (B13) приносит дополнительно $10 за Port Huron. Другие компании могут купить такое право за $50.',
      },
      labels: {
        'Buy Bridge Token ($50)' => 'Купить жетон моста за $50',
        'Buy Tunnel Token ($50)' => 'Купить жетон тоннеля за $50',
        'CGR Formation' => 'Образование CGR',
        'Corporations must pay back loans or forcefully be merged into the CGR. Presidents may contribute personal cash but may not sell shares. CGR does not form if all corporations pay back their loans' => 'Компании должны погасить займы. Дороги с непогашенными займами войдут в CGR. Президенты могут доплатить личными деньгами, но не могут продавать акции. Если все долги погашены, CGR не образуется.',
        'Alternate Destinations' => 'Альтернативные пункты назначения',
        'Use alternate destinations for corporations; see rules for more details' => 'Использовать альтернативные пункты назначения компаний согласно правилам.',
        'Unlimited +10 bonus tokens' => 'Жетоны бонуса +10 без ограничения',
        'Unlimited Bridge & Tunnel Tokens (As opposed to normal limit of 3 each)' => 'Для мостов и тоннелей доступно любое число жетонов вместо обычных трёх каждого вида.',
        '8-train variant' => 'Вариант с поездом 8',
        'Replaces diesel trains with $1000 8-trains (and $350 trade in discount)' => 'Вместо дизелей используются поезда 8 за $1000. Скидка при сдаче старого поезда — $350.',
      },
    )
  end
end
