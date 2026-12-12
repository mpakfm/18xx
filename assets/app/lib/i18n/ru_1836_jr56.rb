# frozen_string_literal: true

require 'lib/i18n/ru_1836_jr30'

module Lib
  module I18n
    class Ru1836Jr56Text < RuGameText
      def description(company)
        return Ru1836Jr30.description(company) if %w[ACC E-SF CdH].include?(company.id)

        super
      end

      def label(text)
        case text
        when /\APay (.+) to cover loans\z/ then "Внести #{Regexp.last_match(1)} в погашение займов"
        when /\A(.+) Formation: Discard Trains\z/ then "Образование #{Regexp.last_match(1)}. Сбросьте лишние поезда."
        else super
        end
      end
    end

    Ru1836Jr56 = Ru1836Jr56Text.new(
      cards: {
        'RdP' => 'Компания-владелец может поставить жетон «+20» в любой город или посёлок. Каждый раз, когда поезд этой компании посещает этот пункт, он приносит дополнительно 20 F.',
      },
      labels: {
        'Diesel variant' =>
          'Вариант с дизелями',
        'Replaces 8-trains with $1100 Diesels (and $300 trade in discount)' =>
          'Вместо поездов 8 используются дизели за 1100 F. При сдаче поезда 4, 5 или 6 скидка составляет 350 F.',
        'Borrow Train' =>
          'Взять поезд во временное пользование',
        'Pass (Borrow Train)' =>
          'Пропустить заимствование поезда',
        'Emergency Fundraising' =>
          'Экстренный сбор средств',
        'Nationalization - Loan payoffs' =>
          'Национализация. Погашение займов',
        'Escrow Calculation - Undo if you see this' =>
          'Расчёт резерва. Если этот шаг появился на экране, отмените последнее действие.',
        'Choose token(s) to remove' =>
          'Выберите станции для удаления',
        'Payoff Loans' =>
          'Погасить займы',
        'Take Loans' =>
          'Взять займы',
        'Inter train buy/sell at face value' =>
          'Покупка и продажа поездов между компаниями по номиналу',
        '3 train limit' =>
          'Лимит в 3 поезда',
        'May borrow a train when trainless*' =>
          'Может временно взять поезд, если своих нет*',
        '20 Share Corporation' =>
          'Компания с 20 акциями',
        'Share price may not change' =>
          'Биржевой курс зафиксирован',
        'Share price may not change until this corporation has owned a permanent train' =>
          'Курс остаётся фиксированным до приобретения компанией первого постоянного поезда.',
        'May not pay dividends' =>
          'Дивиденды запрещены',
        'Must withhold earnings until this corporation has owned a permanent train' =>
          'До приобретения первого постоянного поезда компания обязана оставлять весь доход в кассе.',
        'Escrow Cap' =>
          'Капитализация с резервом',
        'New corporations will be capitalized for the first 5 shares sold. The money for the last 5 shares is held in escrow until the corporation has destinated' =>
          'Выручка за первые пять проданных акций поступает новой компании сразу. Деньги за оставшиеся пять хранятся в резерве, пока компания не соединится с пунктом назначения.',
        'Incremental Cap' =>
          'Постепенная капитализация',
        'New corporations will be capitalized for all 10 shares as they are sold regardless of if a corporation has destinated' =>
          'Новая компания получает деньги за каждую из десяти акций по мере продажи, независимо от соединения с пунктом назначения.',
        'Full Cap' =>
          'Полная капитализация',
        'New corporations will be capitalized for 10 x par price when 60% of the IPO is sold' =>
          'Когда из первичного предложения продано 60%, новая компания получает десятикратный номинал.',
        'Towns can be upgraded' =>
          'Можно улучшать посёлки',
        'Single town tiles can be upgraded to plain track or yellow cities. Double town tiles can be upgraded to green cities' =>
          'Тайл с одним посёлком можно заменить простым путём или жёлтым городом. Тайл с двумя посёлками можно заменить зелёным городом.',
        'Loans may not be taken' =>
          'Новые займы запрещены',
        'Outstanding loans must be repaid and no more loans may be taken' =>
          'Погасите все непогашенные займы. Брать новые больше нельзя.',
        '20% to start (30% to start once the last 2-train is purchased)' =>
          'Для запуска — 20%, после последнего поезда 2 — 30%.',
        'An unstarted corporation needs 20% sold from the IPO to start for the first time (30% if the last 2-train
            has been purchased)' =>
          'Для запуска новой компании нужно продать 20% из первичного предложения. После покупки последнего поезда 2 порог возрастает до 30%.',
        '30% to start (40% to start once the last 3-train is purchased)' =>
          'Для запуска — 30%, после последнего поезда 3 — 40%.',
        'An unstarted corporation needs 30% sold from the IPO to start for the first time (40% if the last 3-train
            has been purchased)' =>
          'Для запуска новой компании нужно продать 30% из первичного предложения. После покупки последнего поезда 3 порог возрастает до 40%.',
        '40% to start (Incremental Cap and 50% to start once the last 4-train is purchased)' =>
          'Для запуска — 40%, после последнего поезда 4 — 50%. Переход на постепенную капитализацию.',
        'An unstarted corporation needs 40% sold from the IPO to start for the first time (50% if the last 4-train
             has been purchased)' =>
          'Для запуска новой компании нужно продать 40% из первичного предложения. После покупки последнего поезда 4 порог возрастает до 50%.',
        '50% to start (Full Cap and 60% to start once the last 5-train is purchased)' =>
          'Для запуска — 50%, после последнего поезда 5 — 60%. Переход на полную капитализацию.',
        'An unstarted corporation needs 50% sold from the IPO to start for the first time (60% if the last 5-train
            has been purchased)' =>
          'Для запуска новой компании нужно продать 50% из первичного предложения. После покупки последнего поезда 5 порог возрастает до 60%.',
        '60% to start' =>
          'Для запуска нужно продать 60%',
        'An unstarted corporation needs 60% sold from the IPO to start for the first time' =>
          'Чтобы новая компания начала работать, нужно продать 60% из первичного предложения.',
        'CGR Formation' =>
          'Образование MESS',
        'Corporations must pay back loans or forcefully be merged into the CGR. Presidents may contribute personal cash but may not sell shares. CGR does not form if all corporations pay back their loans' =>
          'Компании должны погасить займы. Дороги с непогашенными займами войдут в MESS. Президенты могут доплатить личными деньгами, но не могут продавать акции. Если все долги погашены, MESS не образуется.',
        'Remove Port Token' =>
          'Уберите жетон порта',
        'New Corporations are Incremental Cap' =>
          'Новые компании получают деньги по мере продажи акций',
        'Does not affect corporations which have already been parred' =>
          'Условия компаний с уже назначенным номиналом сохраняются.',
        'New Corporations are Full Cap' =>
          'Новые компании получают полную капитализацию',
      },
    )
  end
end
