# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru18NewEngland = RuGameText.new(
      cards: {
      },
      labels: {
        'Reserve or Form Minors' => 'Зарезервировать или открыть минорки',
        'Convert or Merge Minor Corporation' => 'Преобразовать минорку или объединить её с другой',
        'Choose Major Corporation' => 'Выберите крупную компанию',
        'Failed merge, please undo' => 'Слияние не состоялось. Отмените действие.',
        'Buy Shares Post Merge' => 'Купить акции после слияния',
        'Choose token to remove' => 'Выберите станцию для удаления',
        'Choose which duplicate token to remove.' => 'Выберите, какую из дублирующих станций удалить.',
        'Redeem Shares' => 'Выкупить акции',
        'Skip (Redeem)' => 'Пропустить выкуп',
        'Issue Shares' => 'Выпустить акции',
        'Skip (Issue Shares)' => 'Пропустить выпуск акций',
      },
    )
  end
end
