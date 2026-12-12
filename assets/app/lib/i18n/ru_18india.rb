# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    class Ru18IndiaText < RuGameText
      def description(company)
        text = company.desc.to_s
        if (match = /\ACertificate for (\d+%) of (.+?)\./.match(text))
          details = ["Сертификат на #{match[1]} акций #{match[2]}."]
          details << 'Компания получает директора и запускается.' if text.include?('Converts to DIRECTED')
          details << 'Включает гарантийное обязательство.' if text.include?('Has a Guaranty Warrant')
          return details.join(' ')
        end
        return 'В фазе IV можно обменять на 10% акций GIPR, доплатив биржевую стоимость акции за вычетом ₹100.' if company.id.start_with?('RB')

        super
      end
    end

    Ru18India = Ru18IndiaText.new(
      cards: {
        'P1' => 'Особых свойств нет.',
        'P2' => 'Дополнительно уложите один жёлтый тайл и закройте приватку.',
        'P3' => 'Дополнительно улучшите один тайл и закройте приватку.',
        'P4' => 'Снизьте общие расходы на рельеф в одном операционном раунде на ₹40 и закройте приватку.',
        'P5' => 'Бесплатно поставьте станцию, даже если все места заняты, и закройте приватку.',
        'P6' => 'Получите ювелирную концессию и закройте приватку.',
        'GW' => 'Если компания не выплачивает дивиденды, гарантийное обязательство приносит 5% стоимости акции. Прекращает действие в начале фазы IV.',
      },
      labels: {
        'GIPR may not operate' => 'GIPR пока не работает',
        'GIPR may not operate operate before phase II.' => 'GIPR начинает работу не раньше фазы II.',
        'Phase IV trains available' => 'Доступны поезда фазы IV',
        'All Phase IV trains are simultaneously available.' => 'Все типы поездов фазы IV становятся доступны одновременно.',
        'Guaranty Warrants expire' => 'Истекают гарантийные обязательства',
        'Guaranty Warrants immediately expire.' => 'Гарантийные обязательства немедленно прекращают действие.',
        'May convert Railroad Bonds' => 'Обмен железнодорожных облигаций',
        'May convert Railroad Bonds to a GIPR share as a stock action.' => 'В качестве действия фондового раунда можно обменять облигацию на акцию GIPR.',
        'Gauge Change no longer placed' => 'Новые маркеры смены колеи отменены',
        'Gauge Change markers are no longer placed with new track.' => 'При строительстве пути новые маркеры смены колеи больше не ставятся.',
        'Gauge Change may be removed' => 'Снятие маркеров смены колеи',
        'Gauge Change markers may be removed as a track action.' => 'Можно убрать маркер смены колеи вместо строительства пути.',
      },
    )
  end
end
