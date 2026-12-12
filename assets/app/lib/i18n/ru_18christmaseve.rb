# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    class Ru18ChristmasEveText < RuGameText
      def description(company)
        if company.id == 'SC' && (match = /president's share \((\d+%)\) of (\S+)/.match(company.desc.to_s))
          return "Покупатель получает президентский сертификат #{match[2]} (#{match[1]}) и сразу устанавливает номинал. #{super}"
        end

        super
      end
    end

    Ru18ChristmasEve = Ru18ChristmasEveText.new(
      cards: {
        'SC' => 'Приватка закрывается, когда связанная с ней компания покупает первый поезд. Компании не могут купить эту приватку.',
        'SCCC' => 'Пока приваткой владеет игрок, H9 заблокирован.',
        'DW' => 'Пока приваткой владеет игрок, в F3 нельзя поставить станцию.',
        'DI' => 'Покупатель сертификата дополнительно получает 10% акций Baltimore and Ohio.',
        'ENX' => 'Компания получает ещё $40 за каждый рейс, который посещает и Bar (F7), и DC (C10).',
        'CH' => 'Выберите один поезд компании. Он приносит ещё $10 за каждую комнату, в которой остановился хотя бы раз. Красные внешние направления не учитываются.',
      },
      labels: {
        'D Trigger' => 'Отсчёт конца партии при D',
        'After the purchase of the first D, game ends end of the following OR set' => 'После покупки первого D партия завершается в конце следующей серии операционных раундов.',
      },
    )
  end
end
