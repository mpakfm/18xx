# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    class Ru1841Text < RuGameText
      def description(company)
        case company.desc
        when 'Pays L.20 at the end of each Stock Round'
          'В конце каждого фондового раунда владелец получает 20 лир.'
        when /\ACan start the (\S+) (Minor|Major) Corporation\z/
          railway, size = Regexp.last_match.captures
          "Концессия даёт право открыть #{size == 'Minor' ? 'минорку' : 'крупную компанию'} #{railway}."
        end
      end

      def label(text)
        case text
        when /\AUpgrade to the president's share of (.+?)\. Cost: (.+)\z/
          "Обменять на президентский сертификат #{Regexp.last_match(1)} с доплатой #{Regexp.last_match(2)}"
        when /\AUpgrade to a full share of (.+?)\. Cost: (.+)\z/
          "Обменять на полную акцию #{Regexp.last_match(1)} с доплатой #{Regexp.last_match(2)}"
        when /\ANo exchange for (.+) and receive: (.+)\z/
          "Отказаться от обмена на акцию #{Regexp.last_match(1)} и получить #{Regexp.last_match(2)}"
        when /\ADon't upgrade to the president's share of (.+), just receive a normal share\z/
          "Получить обычную акцию #{Regexp.last_match(1)}"
        when /\ABuy one share of (.+) for (.+)\z/
          "Купить одну акцию #{Regexp.last_match(1)} за #{Regexp.last_match(2)}"
        else super
        end
      end
    end

    Ru1841 = Ru1841Text.new(labels: {
      'Player to player purchases' => 'Прямые сделки между игроками',
      'Allow players to buy stock/concessions directly from other players' => 'Игроки могут покупать акции и концессии друг у друга.',
      '1841lite map and rules' => 'Карта и правила 1841lite', 'Smaller map, train roster, and bank for a shorter game' => 'Для короткой партии используются меньшая карта, сокращённый набор поездов и меньший банк.',
      'Version 1' => 'Редакция 1', 'Original auction, map and corporations' => 'Аукцион, карта и компании первой редакции.',
      'Use Version 2 SFLi formation' => 'Образование SFLi по второй редакции',
      'For Version 1 rules, allow SFLi to run during the OR it is formed the same as Version 2' => 'При игре по первой редакции SFLi может ходить в том же операционном раунде, в котором образовалась.',
      'Concessions Close' => 'Закрытие концессий', 'All concessions are discarded from the game' => 'Все концессии выходят из игры.',
      'Phase4 Regions' => 'Границы в фазе 4', 'Conservative Zone border is eliminated; The Austrian possesions are limited to Veneto' => 'Граница консервативной зоны исчезает. Из австрийских владений остаётся только Veneto.',
      'Ferdinandea Secession' => 'Раздел Ferdinandea', 'The IRSFF is broken into two corporations' => 'IRSFF разделяется на две компании.',
      'Tuscan Merge' => 'Слияние в Tuscany', 'Corporations in Tuscany are merged together' => 'Компании в Tuscany объединяются.',
      'Phase5 Regions' => 'Границы в фазе 5', 'Austrian possessions are eliminated; 1859-1866 Austrian border is deleted' => 'Австрийские владения ликвидированы. Австрийская граница 1859–1866 годов исчезает.',
      'Bid on Selected Concession' => 'Повысить ставку за выбранную концессию', 'Bid on Concession' => 'Сделать ставку за концессию',
      'Buy New Tokens' => 'Купить новые жетоны станций', 'Choose share price' => 'Выберите цену акции', 'Optional share buy' => 'Покупка акции по желанию',
      'Choose president share to exchange IRSFF president share for' => 'Выберите президентский сертификат в обмен на президентский сертификат IRSFF.',
      'Choose share to exchange IRSFF share for' => 'Выберите акцию в обмен на акцию IRSFF.',
      'Continue with share purchase round' => 'Продолжить раунд покупки акций', 'Choose share upgrade' => 'Выберите вариант обмена акции',
      'Choose token to remove' => 'Выберите станцию для удаления', 'Transform minor into major' => 'Преобразовать минорку в крупную компанию',
      'Buy a Token From Another Corporation' => 'Купить станцию у другой компании', 'Skip (Buy a Token)' => 'Пропустить покупку станции',
      'Choose corporation to form' => 'Выберите компанию, которая образуется при слиянии',
      'Corporate Sell then Buy Shares' => 'Компания продаёт, затем покупает акции',
      'Pass (Corporate Share)' => 'Пас в торгах акциями от имени компании', 'Done (Corporate Share)' => 'Завершить сделки компании с акциями',
      'Sell then Buy Shares or Concessions' => 'Продажа, затем покупка акций или концессий',
      'Token Emergency Money Raising' => 'Экстренный сбор денег на станции',
    })
  end
end
