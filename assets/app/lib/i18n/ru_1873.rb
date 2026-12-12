# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    class Ru1873Text < RuGameText
      def description(company)
        case company.desc
        when /\AMine in (.+?)\. Machine revenue: ([\d\/]+)\. Switcher revenue: ([\d\/]+)/
          "Шахта в #{Regexp.last_match(1)}. Доход от машин — #{Regexp.last_match(2)}, от маневровых локомотивов — #{Regexp.last_match(3)}."
        when /\AConcession for Railway (.+?) in (.+?)\. Total concession tile cost: (.+)\z/
          "Концессия на дорогу #{Regexp.last_match(1)} в #{Regexp.last_match(2)}. Общая стоимость укладки концессионного пути — #{Regexp.last_match(3)}."
        when /\APurchase Option for Public Mining Company (.+)\z/ then "Право покупки публичной горной компании #{Regexp.last_match(1)}."
        when /\APurchase Option for Railway (.+)\z/ then "Право покупки железной дороги #{Regexp.last_match(1)}."
        else super
        end
      end
    end

    Ru1873 = Ru1873Text.new(
      cards: {
      },
      labels: {
        'HBE GHE available' => 'Концессии HBE и GHE',
        'HBE and GHE concessions become active' => 'Концессии HBE и GHE вступают в силу.',
        'NWE SHE KEZ ?' => 'Возможная активация NWE, SHE и KEZ',
        'NWE, SHE and KEZ concessions may be activated' => 'Теперь можно активировать концессии NWE, SHE и KEZ.',
        'NWE SHE KEZ available, WBE ?' => 'Концессии NWE, SHE и KEZ, возможность активации WBE',
        'NWE, SHE and KEZ concessions become active; WBE may be activated' => 'Концессии NWE, SHE и KEZ вступают в силу. Теперь можно активировать WBE.',
        'WBE QLB available' => 'Концессии WBE и QLB',
        'WBE and QLB concessions become active' => 'Концессии WBE и QLB вступают в силу.',
        'End of game triggered' => 'Начался отсчёт до конца партии',
        'Game will end after 2nd full set of ORs after this' => 'Партия завершится после второй следующей полной серии операционных раундов.',
        'Level 1 Maintenance' => 'Обслуживание, уровень 1',
        'Level 2 Maintenance' => 'Обслуживание, уровень 2',
        'Level 3 Maintenance' => 'Обслуживание, уровень 3',
        'Sell then Buy Certificates or Form Public Mine' => 'Продать, затем купить сертификаты или открыть публичную горную компанию',
        'Buy Compulsory Train' => 'Купить обязательный поезд',
        'Select Private Mines' => 'Выберите частные шахты',
        'Buy Independent Mines' => 'Купить независимые шахты',
        'Bid on Premium' => 'Сделать ставку за надбавку',
        'Reassign Switchers' => 'Перераспределить маневровые локомотивы',
        'Select exactly two mines to swap switchers between' => 'Выберите две шахты для обмена маневровыми локомотивами.',
        'Close Mine' => 'Закрыть шахту',
        'Convert to 5 Share' => 'Преобразовать в компанию с пятью акциями',
        'Stay Open' => 'Оставить шахту открытой',
        'Do not convert' => 'Отказаться от преобразования',
        'Draft Private Mines and Concessions' => 'Выбор частных шахт и концессий',
        'Unlock WBE Hexes' => 'Открытие гексов WBE',
        'Tiles may be placed on WBE concession route' => 'На концессионном маршруте WBE теперь можно укладывать тайлы.',
        'All-Aboard Games map' => 'Карта All-Aboard Games',
        'Hex F7 has a 100 ℳ terrain cost instead of 50 ℳ' => 'В гексе F7 рельеф стоит 100 ℳ вместо 50 ℳ.',
      },
    )
  end
end
