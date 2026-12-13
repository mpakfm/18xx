# frozen_string_literal: true

require 'lib/rules_matrix_topics'
require 'lib/rules_matrix_books'

module Lib
  module RulesMatrix
    # Rulebook PDF pages use the printed numbers, except that the 18USA link
    # points to the publisher's download page. Its cells also cite the section.
    GAMES = {
      '1830' => ['Mayfair 2011', 'https://www.lookout-spiele.de/upload/en_1830.html_Rules_1830_EN.pdf'],
      '1846' => ['GMT 2021', 'https://gmtwebsiteassets.s3.us-west-2.amazonaws.com/1846/1846-RULES-2021.pdf'],
      '18USA' => ['All-Aboard Games 2022', 'https://boardgamegeek.com/filepage/238949/18usa-rules-all-aboard-games-2022'],
    }.freeze

    BOOKS = GAMES.merge(
      '1862' => ['GMT 2019', 'https://gmtwebsiteassets.s3-us-west-2.amazonaws.com/1862/1862_TRAIN_RULES-Final.pdf'],
      '1822PNW' => ['All-Aboard Games 2023', 'https://boardgamegeek.com/filepage/269597/1822pnw-rules'],
    ).freeze
    TOPICS = INDEX.transform_values(&:first).freeze
    SECTIONS = INDEX.values.flat_map(&:last).to_h { |number, id, *| [id, number] }.freeze
    SOURCE_ROOT = 'https://github.com/mpakfm/18xx/blob/88413cee999f6fbb9e63aac70e2fba3f79ef718b/'
    RURAL_JUNCTION_CARD = 'https://github.com/mpakfm/18xx/blob/88413cee999f6fbb9e63aac70e2fba3f79ef718b/lib/engine/game/g_18_usa/entities.rb#L526-L550'

    Answer = Struct.new(:value, :short, :detail, :page, :section, :card_url)
    Question = Struct.new(:id, :topic, :label, :aliases, :answers)

    def self.answer(value, short, detail, page, section, card_url = nil)
      Answer.new(value, short, detail, page, section, card_url)
    end

    NOT_APPLICABLE = Answer.new(:na, ['Not applicable', 'Неприменимо']).freeze
    UNVERIFIED = Answer.new(:unknown, ['Not verified', 'Пока не проверено']).freeze

    def self.private_answers(usa_answer)
      { '1830' => NOT_APPLICABLE, '1846' => NOT_APPLICABLE, '18USA' => usa_answer }
    end

    BOOK_QUESTIONS = [
      Question.new('cash', 'setup', ['How much cash per player with four players?', 'Сколько денег у каждого при игре вчетвером?'],
                   'starting capital стартовый капитал деньги кэш наличные', {
        '1830' => answer(600, ['$600', '$600'], ['Paid before buying private companies.', 'Выдаются до покупки приваток.'], 8, '§ 1.2'),
        '1846' => answer(400, ['$400', '$400'], ['Each player starts with $400 at every standard player count.',
                                                'Каждый начинает с $400 при любом штатном числе игроков.'], 2, '§ 2.2'),
        '18USA' => answer(315, ['$315', '$315'], ['Use the four-player column in the setup table.', 'Берите столбец для четырёх игроков.'], 4, '§ 2'),
      }),
      Question.new('float', 'stock', ['What does a corporation need to float?', 'Что нужно для флоата корпорации (float)?'],
                   'float floating flotation флоат флот флотация флотирование запуск корпорации открыть компанию', {
        '1830' => answer(:sixty, ['60% from the initial offering', '60% из первичного предложения'],
                         ['Shares sold back to the market still count towards the 60%.', 'Акции, проданные затем в рынок, засчитываются в порог 60%.'], 15, '§ 6.3'),
        '1846' => answer(:president, ['Buy the 20% president’s certificate', 'Купить президентский сертификат 20%'],
                         ['Set the initial share price and pay twice that price to the corporation.', 'Назначьте начальную цену акции и заплатите в кассу компании две такие цены.'], 5, '§§ 5.12, 5.34'),
        '18USA' => answer(:auction, ['Win the auction for the presidency', 'Выиграть аукцион за президентский сертификат'],
                          ['The opening bid is at least $100. The company sizes available depend on the phase.',
                           'Начальная ставка от $100. Допустимый размер компании зависит от фазы.'], 9, '§ 11.6'),
      }),
      Question.new('capital', 'stock', ['How much money goes into the treasury at launch?', 'Сколько получает касса при запуске?'],
                   'capitalisation capitalization par номинал пар капитализация казна', {
        '1830' => answer(:full, ['10 × par', '10 × номинал'], ['The bank pays the full amount at the end of the stock round in which the corporation floats.',
                                                             'Банк вносит всю сумму в конце того фондового раунда, в котором запустилась компания.'], 15, '§ 6.3'),
        '1846' => answer(:incremental, ['2 × initial price; IC gets a bonus', '2 × начальная цена, у IC бонус'],
                         ['Later treasury share sales bring in more cash. Illinois Central also receives one initial share price from the bank at launch.',
                          'Продажи акций из казны пополняют кассу. При запуске Illinois Central банк дополнительно вносит одну начальную цену акции.'], 5, '§§ 5.33–5.35'),
        '18USA' => answer(:funding, ['2 × share price less contributed privates', '2 × цена акции за вычетом внесённых приваток'],
                          ['Use the starting market price. Subtract the face value of contributed privates, with a minimum cash payment to the company of $0.',
                           'Берут начальную биржевую цену и вычитают номиналы внесённых приваток. Минимальный денежный взнос в кассу — $0.'], 10, '§ 11.6'),
      }),
      Question.new('short', 'stock', ['Can a player short shares?', 'Можно ли шортить акции?'],
                   'short selling shorting короткая продажа зашортить шорты', {
        '1830' => answer(:no, ['No', 'Нет'], ['Sell certificates you hold.', 'Продавать можно свои сертификаты.'], 14, '§ 6.1'),
        '1846' => answer(:no, ['No', 'Нет'], ['Sell shares from your holdings under the stock-round sale restrictions.',
                                               'Продаются акции из вашего портфеля с учётом ограничений фондового раунда.'], 5, '§ 5.2'),
        '18USA' => answer(:conditional, ['Yes, for eligible 5- and 10-share companies', 'Да, для 5- и 10-акционных компаний с ограничениями'],
                          ['No shorts in phase 8, in the round of formation, against your own holdings, or in liquidation or acquisition.',
                           'Шорт запрещён в фазе 8, в раунд открытия, при наличии собственных акций компании, а также при ликвидации или поглощении.'], 9, '§§ 8, 11.2'),
      }),
      Question.new('track', 'or', ['How many ordinary track actions per turn?', 'Сколько обычных укладок пути за ход?'],
                   'lay track tile upgrade build уложить тайл строительство улучшить путь', {
        '1830' => answer(:one, ['One lay or upgrade', 'Одна укладка или улучшение'],
                         ['The ordinary construction step allows a single tile action.', 'На обычном шаге строительства разрешено одно действие с тайлом.'], 18, '§ 7.2.1'),
        '1846' => answer(:two, ['One yellow lay plus one lay or upgrade', 'Жёлтый тайл плюс ещё одна укладка или улучшение'],
                         ['The two actions may be taken in either order. The normal minimum terrain cost is $20 per tile.',
                          'Действия можно выполнить в любом порядке. Обычная минимальная стоимость каждого тайла — $20.'], 6, '§ 6.4'),
        '18USA' => answer(:paid, ['Up to two; the second costs $20', 'До двух, второе действие стоит $20'],
                          ['At most one ordinary upgrade. A tile laid this turn cannot also be upgraded this turn.',
                           'Из двух обычных действий только одно может быть улучшением. Только что уложенный тайл в этот же ход улучшить нельзя.'], 11, '§ 12.2'),
      }),
      Question.new('half-pay', 'or', ['Can a corporation pay partial dividends, such as half pay?', 'Можно ли выплатить часть дохода, например половину?'],
                   'half-pay half pay half payout dividend полувыплата полудивиденд дивиденды половинная выплата', {
        '1830' => answer(:no, ['No', 'Нет'], ['Choose full dividends or withhold the run revenue.', 'Либо распределите выручку целиком, либо оставьте её в кассе.'], 22, '§ 7.5'),
        '1846' => answer(:half_1846, ['Yes', 'Да'], ['Round the half retained down to a multiple of $10 and distribute the rest. On $250, retain $120 and pay $13 per share.',
                                                'Удерживаемую половину округляют вниз до десятков. При $250 оставляют $120 и выплачивают по $13 на акцию.'], 9, '§ 6.71'),
        '18USA' => answer(:half_18usa, ['Yes', 'Да'], ['For a 10-share company, round the payout up to the nearest $10 and the retained half down.',
                                               'У 10-акционной компании выплачиваемую половину округляют вверх до десятков, а удерживаемую — вниз.'], 12, '§ 12.5'),
      }),
      Question.new('train', 'or', ['Must a trainless corporation buy a train?', 'Обязана ли компания без поезда купить поезд?'],
                   'forced train purchase emergency ЭПП экстренная покупка паровоз', {
        '1830' => answer(:route, ['Yes, if it has a legal route', 'Да, если есть легальный маршрут'],
                         ['At the end of its turn, check whether a legal route connects at least two cities.', 'В конце хода проверьте, есть ли легальный маршрут как минимум между двумя городами.'], 23, '§ 7.6.2'),
        '1846' => answer(:yes, ['Yes', 'Да'], ['Check after running routes and removing phased-out trains.', 'Проверяют после проезда и удаления поездов, вышедших из эксплуатации.'], 10, '§ 6.86'),
        '18USA' => answer(:no, ['No; ending trainless triggers liquidation', 'Нет. Без поезда в конце хода — ликвидация'],
                          ['Move its share price marker to the liquidation space immediately.', 'Маркер цены сразу переносится в зону ликвидации.'], 12, '§ 12.6'),
      }),
      Question.new('p26-supply', 'privates', ['P26 · How many Rural Junction tiles are supplied?', 'P26 · Сколько тайлов сельского узла в комплекте?'],
                   'приватка сельский узел rural junction private supply запас', private_answers(
        answer(3, ['Three tiles', 'Три тайла'], ['The tiles belong to the Rural Junction ability.', 'Это запас тайлов для способности Rural Junction.'], 22, 'P26', RURAL_JUNCTION_CARD)
      )),
      Question.new('p26-uses', 'privates', ['P26 · How many Rural Junction tiles may be laid?', 'P26 · Сколько тайлов сельского узла можно выложить?'],
                   'приватка сельский узел rural junction private uses использования', private_answers(
        answer(3, ['Up to three', 'До трёх'], ['Lay them on empty city hexes. Rural junctions cannot be adjacent.',
                                                        'Кладите их на пустые городские гексы. Сельские узлы не могут соседствовать.'], 22, 'P26', RURAL_JUNCTION_CARD)
      )),
      Question.new('p27-supply', 'privates', ['P27 · How many Company Town tiles are supplied?', 'P27 · Сколько тайлов рабочего посёлка в комплекте?'],
                   'приватка рабочий поселок company town private supply запас', private_answers(
        answer(3, ['Three different tiles', 'Три разных тайла'], ['The owner chooses the track configuration.', 'Владелец выбирает конфигурацию путей.'], 23, 'P27')
      )),
      Question.new('p27-uses', 'privates', ['P27 · How many Company Town tiles may be laid?', 'P27 · Сколько тайлов рабочего посёлка можно выложить?'],
                   'приватка рабочий поселок company town private uses использования', private_answers(
        answer(1, ['One of the three', 'Один из трёх'], ['After placement the other two tiles go back into the box.', 'После укладки два оставшихся тайла убирают в коробку.'], 23, 'P27')
      )),
      Question.new('score', 'end', ['Does corporate cash count toward the president’s score?', 'Входит ли касса компании в личный результат президента?'],
                   'победа результат очки финальный подсчет победитель win wealth final scoring', {
        '1830' => answer(:no, ['No', 'Нет'], ['Count personal cash, shares at market value and surviving personally owned privates at face value.',
                                              'Считают личные деньги, акции по биржевой цене и сохранившиеся личные приватки по номиналу.'], 24, '§ 8.0'),
        '1846' => answer(:no, ['No', 'Нет'], ['Count personal cash and shares. If the game ends before phase III, add the list price of any privates still held by the player.',
                                              'Считают личные деньги и акции. При окончании до фазы III добавляют номиналы оставшихся у игрока приваток.'], 13, '§ 10'),
        '18USA' => answer(:no, ['No', 'Нет'], ['Add personal cash and the market value of long shares, then subtract the market value of shorts.',
                                               'К личным деньгам прибавляют стоимость обычных акций и вычитают стоимость шортов по текущему курсу.'], 19, '§ 16'),
      }),
    ].freeze

    EXTRA = { 'setup' => %w[cash], 'stock' => %w[short], 'privates' => %w[p26-supply p26-uses p27-supply p27-uses],
              'end' => %w[score] }.freeze
    PAPER_ANSWERS = PRINT_ENTRIES.each_with_object({}) do |(game, entries), rows|
      entries.each do |id, page, section, en, ru, detail_en, detail_ru|
        (rows[id] ||= {})[game] = answer([en, detail_en], [en, ru], [detail_en, detail_ru], page, section)
      end
    end.freeze
    QUESTIONS = INDEX.flat_map do |topic, (_, entries)|
      (entries + EXTRA.fetch(topic, []).map { |id| [nil, id] }).map do |number, id, en, ru|
        book = BOOK_QUESTIONS.find { |q| q.id == id }
        Question.new(id, topic, book ? book.label : [en, ru], [number, book&.aliases].compact.join(' '), (book&.answers || {}).merge(PAPER_ANSWERS.fetch(id, {})))
      end
    end.freeze
  end
end
