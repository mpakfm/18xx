# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    class Ru1840Text < RuGameText
      def description(company)
        case company.desc
        when /\AIncrease income by 20 if tram route runs to or through (\w+)\z/
          "Трамвайный маршрут приносит дополнительно 20, если заканчивается в #{Regexp.last_match(1)} или проходит через этот гекс."
        when /\AIncrease income by 20 if tram route runs to (\w+) \(when red tile is placed\)\z/
          "После укладки красного тайла трамвайный маршрут до #{Regexp.last_match(1)} приносит дополнительно 20."
        end
      end

      def label(text)
        case text
        when /\APosition (\d+)\z/ then "Место в порядке хода — #{Regexp.last_match(1)}"
        when /\AChoose dividend paid to shareholders out of revenue, between (.+?) and (.+?)\. Excess revenue is paid to corporation treasury\.\z/
          "Назначьте дивиденд акционерам от #{Regexp.last_match(1)} до #{Regexp.last_match(2)}. Оставшаяся выручка поступит в кассу компании."
        else super
        end
      end
    end

    Ru1840 = Ru1840Text.new(labels: {
      '3P small map' => 'Малая карта для троих', 'Use the smaller recommended map for three player' => 'Использовать малую карту, рекомендованную для трёх игроков.',
      'Place free Token' => 'Бесплатно поставить станцию', 'Acquire Corporations' => 'Приобрести компании',
      'You can only assign one tram to a line' => 'На каждой линии может работать только один трамвай.',
      'Reassign Trains' => 'Перераспределить трамваи', 'Select a line for each tram' => 'Выберите линию для каждого трамвая.',
      'Bid on Companies' => 'Сделать ставку за компанию', 'Playing Order' => 'Порядок хода',
      'Company Round' => 'Раунд компаний', 'Line Round' => 'Раунд линий', 'Game Ends at conclusion of this Company Round' => 'Партия завершится в конце этого раунда компаний.',
      'Green tiles available in LR2, brown tiles in LR4 and grey tiles in LR5.' => 'Во втором раунде линий открываются зелёные тайлы, в четвёртом — коричневые, в пятом — серые.',
      'Maintenance cost increase when first train bought:' => 'Расходы на содержание меняются при покупке первого поезда соответствующего цвета.',
      'Red → Yellow: -50 ' => 'Красный → жёлтые −50',
      'Pink → Yellow: -200 | Orange: -100 | Red: -50  ' => 'Розовый → жёлтые −200, оранжевые −100, красные −50',
      'Purple → Yellow: -400 | Orange: -300 | Red: -100 | Purple +200  ' => 'Фиолетовый → жёлтые −400, оранжевые −300, красные −100, фиолетовые +200',
    })
  end
end
