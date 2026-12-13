# frozen_string_literal: true

module Formation
  # Use these rules for titles whose float is not the ordinary IPO threshold.
  def formation_rule
    case @meta.title
    when '1856', '1836Jr56'
      add('float', ['20% initially. Later train events raise the threshold to 60%.',
                    'В начале 20%. Поездные события поднимают порог до 60%.'],
          location(@game.method(:event_change_float!)),
          ['An unstarted company needs another ten percentage points sold per threshold change.',
           'При каждом повышении ещё не работавшей компании нужно продать дополнительно 10 процентных пунктов из IPO.'])
    when '1880'
      add('float', ['20% initially, then 40% and 60%', 'В начале 20%, затем 40% и 60%'], location(@game.method(:update_float_percent)),
          ['The threshold checks the president’s holding. Exhausting the IPO also satisfies the check.',
           'Порог проверяют по пакету президента. Полностью распроданное первичное предложение тоже удовлетворяет условию.'])
    when '1880 Romania'
      list = @corporations.map { |c| "#{c.id} #{c.float_percent}%" }.join(', ')
      add('float', ['IPO sales reach the corporation’s threshold', 'Доля проданных акций из IPO достигает порога компании'],
          location(@corporations.first.method(:floated?)), [list, list])
    when '1837', '1824', '1824 Cisleithania'
      example = @corporations.find(&:floatable)
      return unless example

      list = group_values(@corporations.select(&:floatable).map { |c| [c.id, "#{c.float_percent}%"] })
      pair = @meta.title == '1837' ? ['Meet the threshold set for that railway', 'Достичь порога, установленного для этой дороги'] :
        ['Meet the threshold, set par and place the presidency with a player', 'Достичь порога, назначить номинал и передать президентство игроку']
      add('float', pair, location(example.method(:floated?)), @sample.map { |s| "#{s}\n#{list}" })
    when '1862 Solo'
      add('float', ['Three share certificates of the company in the solo player’s hand', 'У соло-игрока три сертификата акций этой компании'],
          'lib/engine/game/g_1862_solo/step/buy_sell_par_shares.rb#L148',
          ['The solo purchase step checks the number of certificates and applies the chartered or unchartered formation procedure.',
           'На шаге покупки соло-правила проверяют число сертификатов и применяют порядок открытия компании с хартией или без неё.'])
    when '18 India'
      add('float', ['Directed companies float on taking the director’s share. Management uses a separate threshold.',
                    'Директорская акция запускает компанию. При управлении менеджером действует отдельный порог.'],
          'lib/engine/game/g_18_india/corporation.rb#L56',
          ['A manager or director must first be installed. In particular, GIPR may not operate before phase II.',
           'Сначала нужен менеджер или директор. Для GIPR отдельно действует запрет на работу до фазы II.'])
    when 'Rolling Stock', 'Rolling Stock Stars'
      add('float', ['Convert an eligible player-owned company in the IPO round', 'Преобразовать подходящую компанию игрока в корпорацию в раунде IPO'],
          'lib/engine/game/g_rolling_stock/step/ipo_company.rb#L29',
          ['The owner chooses an available opening price and pays the difference between the shares received and the value contributed.',
           'Владелец выбирает доступную начальную цену и доплачивает разницу между стоимостью получаемых акций и внесённой компании.'])
    end
  end
end
