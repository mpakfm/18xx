# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru18Tokaido = RuGameText.new(
      cards: {
        'KRC' => 'Пока приваткой владеет игрок, D8 заблокирован. Других особых свойств нет.',
        'SRT' => 'Для компании-владельца укладка каждого горного тайла стоит на ¥20 меньше.',
        'FM' => 'Компания может назначить рыбный рынок одному порту C13, E3, F10, G1 или J10. До конца партии каждый её маршрут в этот порт приносит ещё ¥10. Другого дохода компании приватка не даёт.',
        'SMT' => 'Купив у игрока эту приватку, компания сразу получает дополнительный жетон станции. Установка стоит ¥40. Приватка закрывается при покупке.',
        'ST' => 'Выберите один поезд компании. Он получает ¥10 за каждый посещённый город. Посёлки, порты и соединения не учитываются. Другого дохода компании приватка не даёт. После покупки компанией никогда не закрывается.',
      },
      labels: {
        'Triggers End Game' => 'Начался отсчёт до конца партии',
        'Game ends after next set of ORs when D train purchased or exported, purchasing a D train triggers a stock round immediately after current OR' => 'После покупки или экспорта D партия завершается в конце следующей серии операционных раундов. При покупке D сразу после текущего операционного раунда начинается фондовый раунд.',
        'Local 普通' => 'Местный 普通',
        '[newbie variant] slightly expanded tileset, removes yellow zone from stock market' => 'Вводный вариант. Немного больше тайлов, жёлтая зона биржи убрана.',
        'Limited Express 特急' => 'Экспресс 特急',
        '[brutal variant] one less 6 train, 50% to float, 1882-like stock market' => 'Жёсткий вариант. На один поезд 6 меньше, запуск при 50%, биржа как в 1882.',
        'Pass Priority' => 'Приоритет по пасу',
        'player order in stock round determined by order of passing in previous stock round' => 'Очерёдность фондового раунда определяется порядком пасов в предыдущем.',
        'No Discard' => 'Все дороги в игре',
        'skips removing a random railroad corporation from the game' => 'Случайная дорога не убирается из партии.',
        'Snake Draft' => 'Выбор змейкой',
        'snake draft for privates' => 'Приватки выбирают змейкой.',
        'Waterfall Auction' => 'Каскадный аукцион',
        'standard waterfall auction for privates' => 'Обычный каскадный аукцион приваток.',
      },
    )
  end
end
