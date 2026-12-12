# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    class Ru1871PEIText < RuGameText
      def description(company)
        src = company.desc.to_s
        text = super
        case company.id
        when 'MC', 'SB', 'VR'
          road = src[/exchange share of the (.+?)(?: during|\.)/, 1]
          text.sub('Shortline', road || 'Shortline')
        when 'IB'
          match = /isn't (.+?) or (.+?)\./.match(src)
          match ? text.sub('Mainline и Shortline', "#{match[1]} и #{match[2]}") : text
        when 'RA', 'RF'
          text.sub('Mainline', src[/with a (.+?) [Ss]hare/, 1] || 'Mainline')
        when 'ML', 'SL'
          road = src[/certificate of the (.+?)(?: corporation)?\./, 1]
          road ? text.gsub(company.id == 'ML' ? 'Mainline' : 'Shortline', road) : text
        when 'UB'
          match = /with one (.+?) share and one (.+?) share/.match(src)
          match ? text.sub('Mainline', match[1]).sub('случайно выбранной дороги', match[2] == 'Random' ? 'случайно выбранной дороги' : match[2]) : text
        else
          road = src[/Exchanges for a (.+?) share from the bank/, 1]
          road ? "При запуске #{road} обменивается на её акцию из банка." : text
        end
      end
    end

    Ru1871PEI = Ru1871PEIText.new(
      cards: {
        'VR' => 'Блокирует N18 по выбору игрока до обмена. Можно обменять на акцию Shortline из обменного резерва и продолжить продажи и покупку в этот ход.',
        'IB' => 'Можно обменять на акцию из рыночного пула любой компании, кроме Mainline и Shortline. Продажи и покупка в этот ход по-прежнему разрешены.',
        'HSE' => 'Можно продать любой компании, кроме PEIR, за $1–200. Компания может закрыть приватку в любой момент своего операционного хода, чтобы купить поезд из депо.',
        'ML' => 'Покупатель получает президентский сертификат Mainline (20%). Mainline может начать работу сразу после продажи приватки. Приватка закрывается в её операционный ход.',
        'SL' => 'Покупатель получает президентский сертификат Shortline (20%). Приватка закрывается в её операционный ход.',
        'SBC' => 'Прилагается прямой жёлтый тайл. Его укладка расходует обычную укладку и подчиняется обычным ограничениям.',
        'UB' => 'Покупатель получает акцию Mainline и акцию случайно выбранной дороги. Приватка не закрывается. Раз в фондовый раунд владелец может купить для банка одну акцию, объединив кассу банка со своими деньгами.',
        'KM' => 'Всегда принадлежит PEIR. В начале партии в кассе PEIR $200. Закрывается вместе с другими приватками при появлении 4+.',
        'MC' => 'В фондовом раунде можно обменять на акцию Shortline из обменного резерва. После обмена игрок по-прежнему может продавать и покупать акции в этот ход.',
        'SB' => 'В фондовом раунде можно обменять на акцию Shortline из обменного резерва. После обмена игрок по-прежнему может продавать и покупать акции в этот ход.',
        'RA' => 'Покупатель получает акцию Mainline.',
        'RF' => 'Покупатель получает акцию Mainline.',
      },
      labels: {
        '$80 starting price removed' => 'Отмена начального курса $80',
        'Starting at $80 is no longer an option.' => 'Больше нельзя открывать компанию по $80.',
        '$74 starting price removed' => 'Отмена начального курса $74',
        'Starting at $74 is no longer an option.' => 'Больше нельзя открывать компанию по $74.',
        '$65 starting price removed' => 'Отмена начального курса $65',
        'Starting at $65 is no longer an option.' => 'Больше нельзя открывать компанию по $65.',
        'Can Buy Hunslet' => 'Покупка Hunslet',
        'A corporation may purchase the Hunslet from its owning player' => 'Компания может купить Hunslet у игрока-владельца.',
      },
    )
  end
end
