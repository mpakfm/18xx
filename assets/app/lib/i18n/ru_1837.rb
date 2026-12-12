# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    class Ru1837Text < RuGameText
      def description(company)
        english = company.desc.to_s
        case english
        when /\ALocated in (\w+) with (\d+K) starting capital\..+?10% share of (.+?) at the start/
          hex, capital, railway = Regexp.last_match.captures
          "Домашний гекс — #{hex}, начальный капитал — #{capital}. Угольную компанию нельзя продать. Она может водить только поезда G. В начале фондового или операционного раунда её можно обменять на 10% #{railway}."
        when /\ADirector's certificate of the minor company (.+?\))\.? (?:The company )?starts in (.+?) with (\d+K) starting capital\./m
          railway, place, capital = Regexp.last_match.captures
          place = place.gsub('Fün%irchen', 'Fünfkirchen').gsub(' or ', ' или ').sub(', the director chooses,', ' по выбору директора')
          text = "Сертификат директора минорки #{railway}. Домашняя станция — #{place}. Начальный капитал — #{capital}."
          mountain = english.match(/Comes with the Mountain Railway (.+?) that has a value of (\d+K) and a revenue of (\d+K)/)
          return text unless mountain

          "#{text} В комплекте горная дорога #{mountain[1]} номиналом #{mountain[2]} с доходом #{mountain[3]}."
        when /\AA share of the minor company (.+)\./
          "Акция минорки #{Regexp.last_match(1)}."
        when /\AOwning player's companies do not pay the terrain cost when laying a tile on (\w+)\./
          hex = Regexp.last_match(1)
          "Компании владельца не платят за рельеф при укладке тайла в #{hex}. До фазы 3 компании других игроков не могут строить в этом гексе. Горная дорога закрывается в начале фазы 5."
        end
      end

      def label(text)
        case text
        when /\AExchange for (.+) share\z/ then "Обменять на акцию #{Regexp.last_match(1)}"
        when /\AWhen a corporation is trainless and required to buy a train, the president may contribute/
          help = 'Если у компании нет поездов и она обязана купить поезд, президент может доплатить личными деньгами за более дорогой поезд из депо'
          text.include?('from another corporation') ? "#{help} или за поезд другой компании по любой цене." : "#{help}."
        when /\AOptional (KK|UG) Formation\z/ then "Добровольное образование #{Regexp.last_match(1)}"
        when /\A(SD|KK|UG) Formation\z/ then "Образование #{Regexp.last_match(1)}"
        when /\A(SD|KK|UG) forms immediately\z/ then "#{Regexp.last_match(1)} образуется немедленно."
        when /\A(KK|UG) can choose to form at beginning of SR\/OR\z/
          "В начале фондового или операционного раунда можно объявить об образовании #{Regexp.last_match(1)}."
        else super
        end
      end
    end

    Ru1837 = Ru1837Text.new(labels: {
      'Buy Across' => 'Покупка поездов у других компаний', 'Trains can be bought between companies' => 'Компании могут покупать поезда друг у друга.',
      'Remove Italy' => 'Закрытие итальянской части карты', 'Remove tiles in Italy. Italy no longer in play.' => 'Уберите тайлы в Italy. Эта часть карты выходит из игры.',
      'Exchange Coal Companies' => 'Обмен угольных компаний', 'All remaining coal companies are exchanged' => 'Обменяйте все оставшиеся угольные компании на акции.',
      'Mountain Railways Close' => 'Закрытие горных дорог', 'All Mountain Railways close' => 'Все горные дороги закрываются.',
      'Auction Start Packet items' => 'Торги за стартовые сертификаты', 'National Railways' => 'Государственные железные дороги',
      'A train may only be surrendered in order to buy a new train' => 'Сдать поезд можно только при покупке нового.',
    })
  end
end
