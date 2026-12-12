# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1860 = RuGameText.new(
      cards: {
        'BHC' => 'Приватку можно обменять на акцию железнодорожной компании BHI&R.',
        'YHC' => 'Приватку можно обменять на акцию железнодорожной компании FYN.',
        'CMH' => 'Приватку можно обменять на акцию железнодорожной компании C&N.',
        'RPSC' => 'Приватку можно обменять на акцию железнодорожной компании IOW.',
        'FFC' => 'Доступна после покупки первого поезда 6+3. Закрывает все остальные приватки.',
      },
      labels: {
        'Bid on turn to buy' => 'Сделайте ставку за очерёдность покупки',
        'You must buy a company or start a corporation' => 'Купите приватку или откройте железнодорожную компанию.',
        'Fishbourne' => 'Паром Fishbourne',
        'Fishbourne Ferry Company available for purchase.' => 'Fishbourne Ferry Company доступна для покупки.',
        'No Cert Limit' => 'Отмена лимита сертификатов',
        'No limit on certificates/player; Selling doesn\'t reduce share price.' => 'Лимит сертификатов на игрока отменяется. Продажа акций больше не снижает курс.',
        'Southern Forms' => 'Образование Southern',
        'Southern RR forms; No track or token after the next SR.' => 'Образуется Southern RR. После следующего фондового раунда строить путь и ставить станции больше нельзя.',
        '2-3P map' => 'Карта для 2–3 игроков',
        'Use the smaller first edition map suitable for 2-3 players' => 'Использовать меньшую карту первой редакции для 2–3 игроков.',
        'Original insolvency' => 'Неплатёжеспособность по первой редакции',
        'Use the original (first edition) insolvency rules' => 'Применять исходные правила первой редакции для неплатёжеспособных компаний.',
        'Simplified insolvency' => 'Упрощённая неплатёжеспособность',
        'Insolvent corporations run trains for fixed amounts' => 'Поезда неплатёжеспособных компаний приносят фиксированную выручку.',
        'No skipping towns' => 'Посёлки нельзя пропускать',
        'Use the original (first edition) town rules - they can\'t be skipped on runs' => 'По правилам первой редакции маршрут обязан учитывать каждый посещённый посёлок.',
        'First edition rules and map' => 'Карта и правила первой редакции',
        'Use all of the first edition rules (smaller map, original insolvency, no skipping towns)' => 'Использовать малую карту, исходные правила неплатёжеспособности и обязательную остановку в посёлках.',
        'Re-enter hexes' => 'Повторный вход в гекс',
        'Routes may enter the same hex more than once, so long as no track is re-used.' => 'Маршрут может войти в гекс несколько раз, если ни один участок пути не используется повторно.',
        'Non-operated shares worth full value' => 'Полная стоимость акций до первого хода',
        'Shares of unoperated corps sell for full value' => 'Акции компаний, ещё не совершивших операционный ход, продаются по полному курсу.',
      },
    )
  end
end
