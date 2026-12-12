# frozen_string_literal: true

require 'lib/i18n/ru_1822'

module Lib
  module I18n
    module Ru1822MX
      CUBES = 'Мажор или минорка, с фазы 1. При покупке приватка закрывается, а компания получает три строительных ' \
              'кубика из запаса. Ставьте любое их число в любой момент своего этапа стройки в дополнение к укладке. ' \
              'Кубики можно использовать в разные ходы.'
      MAIL = 'Мажор, с фазы 3. За один поезд компания получает в кассу половину суммы базовых доходов первой и последней ' \
             'станций. Модификаторы E, 3/2 и жетона назначения не применяются. Можно закончить маршрут в крупном городе ' \
             'ради дохода от почты. На поезд приходится максимум один контракт. Поезд L не возит почту.'
      CARDS = {
        'P1' => Ru1822::CARDS.fetch('P1'), 'P2' => Ru1822::PERMANENT_TWO,
        'P3' => "Мажор или минорка, с фазы 1. Поезд 3/2P ходит как 3. Доход со всеми бонусами и пульмановским вагоном " \
                "разделите пополам и округлите вверх до десятка долларов. #{Ru1822PNW::SPECIAL_TRAIN}",
        'P4' => Ru1822PNW::LOCAL_TRAIN, 'P5' => Ru1822PNW::PULLMAN, 'P6' => Ru1822PNW::PULLMAN,
        'P7' => 'Мажор, с фазы 3. Для определения порядка хода следующего SR игрок-владелец может объявить двойную ' \
                'сумму наличных. В собственности мажора приватка приносит $20 в зелёной, $40 в коричневой и $60 в серой фазе.',
        'P8' => 'Мажор или минорка, с фазы 1. Вместо обычной укладки улучшите простой путь или посёлок тайлом следующего ' \
                'цвета, даже если этот цвет пока недоступен. Пропускать цвет нельзя. Минорка может улучшать только до зелёного. ' \
                "Остальные ограничения стройки действуют. #{Ru1822PNW::UNTIL_USED}",
        'P9' => Ru1822::CARDS.fetch('P12'), 'P10' => CUBES, 'P11' => CUBES,
        'P12' => Ru1822PNW::REMOVE_TOWN, 'P13' => Ru1822PNW::REMOVE_TOWN,
        'P14' => MAIL, 'P15' => MAIL,
        'P16' => 'Мажор, с фазы 2. Игрок-владелец получает $10. Компания-владелец платит банку $10. Мажор может закрыть ' \
                 'приватку в свой операционный ход, тогда курс падает на одну клетку. Если компания не может заплатить, ' \
                 'приватка закрывается и курс сразу падает.',
        'P17' => Ru1822PNW::COMPANIES.fetch('P12'), 'P18' => Ru1822PNW::COMPANIES.fetch('P13'),
      }.freeze

      LABELS = {
        'Higher Certificate Counts (Prototype Variant)' => 'Повышенный лимит сертификатов (опытный вариант)',
        'Increase certificate limit to 18/14/11 for 3/4/5 player games' =>
          'Лимит сертификатов составляет 18 при трёх игроках, 14 при четырёх и 11 при пяти.',
        'NdeM privatization' => 'Приватизация NdeM', 'NDEM Privatization' => 'Приватизация NdeM',
        'NdeM privatized, runs one last time, auctions token' => 'NdeM совершает последний рейс и выставляет станции на торги.',
        'Cashing out NdeM' => 'Расчёт с акционерами NdeM',
        'Pass (choose token)' => 'Пас при выборе станции', 'Pass (bid on token)' => 'Пас на торгах за станцию',
      }.freeze

      def self.label(text)
        exact = LABELS[text.strip]
        return exact if exact

        case text
        when /\A(.+) is up to select an NDEM token to auction\z/ then "#{Regexp.last_match(1)} выбирает станцию NdeM для торгов."
        when /\A(.+) is up to bid for the NDEM token at (.+)\z/
          "Ход #{Regexp.last_match(1)} на торгах за станцию NdeM в #{Regexp.last_match(2)}."
        when /\A(.+) is choosing a company to buy NDEM token\z/ then "#{Regexp.last_match(1)} выбирает покупателя станции NdeM."
        else
          # The stock and phase tables inherited from 1822 describe the same amounts in pounds.
          label = Ru1822.label(text)
          label&.tr('£', '$')
        end
      end

      def self.company_name(company)
        return 'P16 — VTPN (падение курса)' if company.id == 'P16'
        return 'P3 — IGT (постоянный поезд 3/2)' if company.id == 'P3'

        Ru1822.company_name(company)
      end

      def self.description(company)
        return CARDS[company.id] if CARDS.key?(company.id)

        case company.id
        when /\AC\d+\z/
          text = "Номинал $100. При обмене на президентский сертификат #{company.name.delete_prefix('CONCESSION: ')} засчитайте $100 в оплату."
          company.id == 'C1' ? "#{text} FCM продаётся вместе с M18. Минимальная ставка за комплект — $200." : text
        when /\AM\d+\z/
          location = company.desc[/Starting location is (.+?)\./, 1]
          "Сертификат президента минорки, 50%. Домашняя станция — #{location}." if location
        end
      end
    end
  end
end
