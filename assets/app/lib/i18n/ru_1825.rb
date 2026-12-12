# frozen_string_literal: true

module Lib
  module I18n
    module Ru1825
      LABELS = {
        '4-8 players w/o regionals' => 'Без региональных наборов — 4–8 игроков.',
        'Unpublished Unit 4 map for the north of Scotland' => 'Неизданная карта модуля 4 для севера Scotland.',
        'Regional Kit 1 - Wales' => 'Региональный набор 1 — Wales',
        'Regional Kit 2 - South West England' => 'Региональный набор 2 — South West England',
        'Regional Kit 3 - North Norfolk' => 'Региональный набор 3 — North Norfolk',
        'Extension Kit 1 - Supplementary Tiles' => 'Расширение 1 — дополнительные тайлы',
        'Extension Kit 2 - Advanced Trains' => 'Расширение 2 — усовершенствованные поезда',
        'Extension Kit 3 - Phase Four' => 'Расширение 3 — четвёртая фаза',
        'Extension Kit 5 - Minors for Unit 2' => 'Расширение 5 — минорки для модуля 2',
        'Extension Kit 6 - Advanced Tiles' => 'Расширение 6 — усовершенствованные тайлы',
        'Extension Kit 7 - London, Tilbury and Southend Railway' => 'Расширение 7 — London, Tilbury and Southend Railway',
        'Development Kit 1 - Additional Tiles' => 'Набор развития 1 — дополнительные тайлы',
        'Include 2 addtional 3T and U3 trains with Unit 3' => 'Добавить к модулю 3 два дополнительных поезда типов 3T и U3.',
        'BigBank' => 'Объединённый банк', 'StrictBank' => 'Фиксированный банк',
        'When combining units, add banks from each unit' => 'При объединении модулей сложить размеры их банков.',
        'Do not increase bank size based on number of minors and kits' => 'Размер банка не зависит от числа минорок и наборов.',
        'Dave Berry variant 1: allow double-dits to upgrade to 887/888' =>
          'Вариант Dave Berry №1. Гекс с двумя посёлками можно улучшить до тайла 887 или 888.',
        'Dave Berry variant 2: SECR Changes for Unit 1' => 'Вариант Dave Berry №2. Изменения SECR в модуле 1.',
        'Dave Berry variant 3: Unit 3 map revision' => 'Вариант Dave Berry №3. Пересмотренная карта модуля 3.',
        'Must select at least one Unit if using other options' => 'Для дополнительных опций выберите хотя бы один базовый модуль.',
        'Cannot combine Units 1 and 3 without Unit 2' => 'Для сочетания модулей 1 и 3 нужен также модуль 2.',
        'Cannot add Regionals without Unit 1' => 'Региональные наборы требуют модуля 1.',
        'Cannot add K5 without Unit 2' => 'Для K5 нужен модуль 2.', 'Cannot add K7 without Unit 1' => 'Для K7 нужен модуль 1.',
        'K2 not supported with just Unit 3' => 'K2 нельзя использовать с одним только модулем 3.',
        'K2 not supported without K3' => 'Для K2 нужен K3.',
        'Cannot use extra Unit 3 trains without Unit 3' => 'Для дополнительных поездов модуля 3 нужен сам модуль 3.',
        'Cannot use K1 or K6 with D1' => 'D1 несовместим с K1 и K6.',
        'Cannot use both bank options' => 'Выберите один вариант банка.',
        'Variant DB1 not useful in a Unit 2 only game' => 'DB1 не применим в партии только с модулем 2.',
        'Variant DB2 is for Unit 1' => 'Для DB2 нужен модуль 1.', 'Variant DB3 is for Unit 3' => 'Для DB3 нужен модуль 3.',
        'Unit 4 requires Unit 3' => 'Для модуля 4 нужен модуль 3.',
        'Lay Home Track' => 'Уложить путь на домашнем гексе', 'Place a Token or Lay Track' => 'Поставить станцию или уложить путь',
      }.freeze

      def self.label(text)
        exact = LABELS[text]
        return exact if exact

        case text
        when /\AUnit (\d+)\z/ then "Модуль #{Regexp.last_match(1)}"
        when /\AUnits ([\d+]+)\z/ then "Модули #{Regexp.last_match(1)}"
        when /\ANo Unit\(s\) selected\. Will use Units? ([\d+]+)( and R1\+R2\+R3)? based on player count\z/
          units, regionals = Regexp.last_match.captures
          "Для этого числа игроков автоматически выбран набор #{units}#{' с R1+R2+R3' if regionals}."
        when /\ALease (.+?) train from the bank \((.+)\)\z/
          "Арендовать у банка поезд #{Regexp.last_match(1)} за #{Regexp.last_match(2)}"
        when /\A(.+?) is in receivership \(it has no president\)\. (.+?) has been selected to run its trains\.(.*)\z/m
          corp, player, extra = Regexp.last_match.captures
          text = "У #{corp} нет президента. Маршруты её поездов выбирает #{player}."
          amount = extra[/has spent (.+?) on track/, 1]
          return text unless amount

          "#{text} Затраты на путь, станции и аренду поезда (#{amount}) нужно покрыть выручкой от рейсов. " \
            'Если дохода недостаточно, отмените действия, расходы по которым не удаётся покрыть.'
        end
      end

      def self.description(company)
        company.desc
      end
    end
  end
end
