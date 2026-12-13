# frozen_string_literal: true

module Lib
  module RulesMatrix
    # Stable IDs preserve bookmarked selections in either language.
    INDEX = {
      'setup' => [['Opening round', 'Начало партии'], [
        ['1.1', 'starting-cash', 'Starting cash by player count', 'Сколько денег выдают при разном числе игроков?'],
        ['1.2', 'opening-discount', 'Does an unsold private get cheaper?', 'Дешевеет ли приватка, которую никто не купил?'],
        ['1.3', 'first-sale', 'Are share sales allowed in the opening stock round?', 'Можно ли продавать акции в первом фондовом раунде?'],
        ['1.4', 'advance-bids', 'Can you bid before a private comes up for sale?', 'Можно ли заранее сделать ставку на приватку?'],
      ]],
      'stock' => [['Stock rounds', 'Фондовый раунд'], [
        ['2.1', 'trade-order', 'In what sequence can you buy and sell?', 'В каком порядке можно покупать и продавать акции?'],
        ['2.2', 'multiple-buy', 'How many certificates can you buy in one turn?', 'Сколько сертификатов можно купить за ход?'],
        ['2.3', 'sell-timing', 'When do shares first become eligible for sale?', 'С какого момента разрешена продажа акций?'],
        ['2.4', 'pool-limit', 'How much of one corporation can the market hold?', 'Какая доля одной компании может оказаться в рынке?'],
        ['2.5', 'cert-limit', 'What is the certificate limit by player count?', 'Каков лимит сертификатов при разном числе игроков?'],
        ['2.6', 'ownership', 'What percentage of a corporation can one player hold?', 'Какой долей компании может владеть один игрок?'],
        ['2.7', 'sale-price', 'How does a sale move the share price?', 'Как меняется биржевая цена при продаже?'],
        ['2.8', 'sold-out', 'What happens to the price when shares sell out?', 'Куда движется цена полностью раскупленной компании?'],
        ['2.9', 'buy-then-sell', 'Can you resell shares of that company on the same turn?', 'Можно ли в тот же ход продать акции только что купленной компании?'],
        ['2.10', 'corporate-shares', 'Which shares can a corporation buy?', 'Какие акции может покупать сама компания?'],
        ['2.11', 'stock-end', 'When does the stock round finish?', 'Когда заканчивается фондовый раунд?'],
        ['2.12', 'private-sr', 'Can players trade privates during the stock round?', 'Могут ли игроки торговать приватками в фондовом раунде?'],
      ]],
      'formation' => [['Company formation', 'Открытие компаний'], [
        ['3.1', 'home-at-float', 'Is the home token placed when the corporation floats?', 'Ставится ли домашний жетон при флоате?'],
        ['3.2', 'float'], ['3.3', 'capital'],
        ['3.4', 'par', 'How is the opening share price set?', 'Как назначается начальная цена акции (par)?'],
      ]],
      'or' => [['Operating order', 'Порядок работы компаний'], [
        ['4.1', 'or-order', 'Which corporation operates first?', 'Какая компания ходит первой в операционном раунде?'],
        ['4.2', 'stack-order', 'How are price markers ordered in a shared space?', 'Как располагают маркеры цены на одном делении биржи?'],
      ]],
      'trackwork' => [['Track', 'Пути и тайлы'], [
        ['5.1', 'first-tile', 'Where may track construction begin?', 'Откуда можно начать укладку путей?'], ['5.2', 'track'],
        ['5.3', 'upgrade', 'What new track must an upgrade make available?', 'Какой новый путь должен стать доступен при улучшении?'],
        ['5.4', 'town-upgrade', 'Can town tiles upgrade, and what happens to their towns?', 'Можно ли улучшать тайлы с посёлками и что происходит с посёлком?'],
      ]],
      'tokens' => [['Station tokens', 'Жетоны станций'], [
        ['6.1', 'token-price', 'What do station tokens cost?', 'Сколько стоят жетоны станций?'],
        ['6.2', 'token-count', 'How many stations may be placed in one turn?', 'Сколько жетонов можно поставить за ход?'],
        ['6.3', 'token-place', 'Which cities can receive a new station?', 'В каких городах можно поставить станцию?'],
        ['6.4', 'home-timing', 'When is the home station placed?', 'Когда ставится домашняя станция?'],
      ]],
      'routes' => [['Routes', 'Маршруты'], [
        ['7.1', 'blocked-end', 'Can a route end at a city blocked by rivals?', 'Можно ли закончить маршрут в заблокированном чужими жетонами городе?'],
        ['7.2', 'blocked-through', 'Can a route pass through a city blocked by rivals?', 'Можно ли проехать насквозь через заблокированный город?'],
        ['7.3', 'route-extras', 'Which special restrictions or bonuses affect a run?', 'Какие особые ограничения или бонусы действуют на маршруте?'],
        ['7.4', 'same-hex', 'May a train visit two stops on one tile?', 'Может ли поезд посетить две станции одного тайла?'],
        ['7.5', 'double-head', 'Can two trains operate as one?', 'Можно ли сцеплять поезда для одного маршрута?'],
        ['7.6', 'town-stops', 'How do towns count towards a train’s stop limit?', 'Как посёлки учитываются в лимите остановок поезда?'],
        ['7.7', 'max-revenue', 'Is a corporation required to claim its best run?', 'Обязана ли компания заявить максимальный доход?'],
      ]],
      'dividends' => [['Revenue and dividends', 'Выручка и дивиденды'], [
        ['8.1', 'payout-price', 'How does paying dividends affect the share price?', 'Как выплата дивидендов влияет на курс?'],
        ['8.2', 'treasury-revenue', 'Which dividends go to the corporation?', 'За какие акции компания получает дивиденды в кассу?'],
        ['8.3', 'withhold-price', 'How does withholding revenue affect the price?', 'Что происходит с курсом при удержании выручки?'],
        ['8.4', 'half-pay'],
      ]],
      'trains' => [['Train purchases', 'Покупка поездов'], [
        ['9.1', 'intercompany', 'Can a corporation buy another corporation’s train?', 'Можно ли купить поезд у другой компании?'],
        ['9.2', 'train'],
        ['9.3', 'sell-train', 'Will the bank buy back a train?', 'Можно ли продать поезд обратно банку?'],
        ['9.4', 'emergency-train', 'Which trains qualify for an emergency purchase?', 'Какие поезда доступны при экстренной покупке?'],
        ['9.5', 'minor-train', 'Does a minor have a mandatory train purchase?', 'Обязан ли минор покупать поезд?'],
        ['9.6', 'final-train', 'When does the last train type become available?', 'Когда в продажу поступает последний тип поезда?'],
        ['9.7', 'multi-train', 'How many depot trains may a company buy per turn?', 'Сколько поездов из депо можно купить за ход?'],
      ]],
      'privates' => [['Private companies', 'Приватки'], [
        ['10.1', 'private-transfer', 'Who can trade privates between players, and when?', 'Когда и на каких условиях игроки передают друг другу приватки?'],
        ['10.2', 'private-corp', 'When can corporations buy privates?', 'Когда компании могут покупать приватки?'],
        ['10.3', 'private-block', 'Which privates block construction for other companies?', 'Какие приватки блокируют строительство на карте?'],
        ['10.4', 'private-use', 'Does exercising a private ability close the private?', 'Закрывается ли приватка после использования способности?'],
        ['10.5', 'private-close', 'What closes a private company?', 'Когда закрываются приватки?'],
        ['10.6', 'private-other', 'Are there other ways to acquire or dispose of privates?', 'Как ещё можно получить приватку или избавиться от неё?'],
      ]],
      'president' => [['Presidency', 'Президентство'], [
        ['11.1', 'pres-pool', 'Can the president’s certificate enter the market?', 'Может ли президентский сертификат оказаться в рынке?'],
        ['11.2', 'pres-swap', 'How does the president sell shares and hand over control?', 'Как президент продаёт акции с передачей контроля?'],
        ['11.3', 'pres-tie', 'Who takes the presidency when holdings are tied?', 'Кому переходит президентство при равенстве долей?'],
      ]],
      'phases' => [['Phases', 'Фазы'], [
        ['12', 'phase-table', 'What changes in each phase?', 'Что меняется при переходе из фазы в фазу?'],
      ]],
      'end' => [['End of the game', 'Окончание партии'], [
        ['13.1', 'bankrupt', 'Does a player bankruptcy end the game?', 'Заканчивается ли партия при банкротстве игрока?'],
        ['13.2', 'bank-or', 'When does play stop if the bank breaks in an OR?', 'Когда заканчивается партия, если банк иссяк в операционном раунде?'],
        ['13.3', 'price-end', 'Does reaching the market ceiling end play?', 'Заканчивается ли партия при достижении предельной цены акций?'],
        ['13.4', 'bank-sr', 'What if the bank breaks during a stock round?', 'Что делать, если банк иссяк в фондовом раунде?'],
      ]],
      'secrecy' => [['Public information', 'Открытая информация'], [
        ['14.1', 'player-public', 'Can players see each other’s cash?', 'Видны ли другим игрокам личные деньги?'],
        ['14.2', 'corp-public', 'Can everyone inspect a corporate treasury?', 'Видна ли всем касса каждой компании?'],
        ['14.3', 'trade-public', 'Which transaction amounts are disclosed?', 'Какие суммы сделок раскрываются всем?'],
        ['14.4', 'bank-public', 'Can players inspect the bank’s cash?', 'Можно ли посмотреть остаток денег в банке?'],
      ]],
      'components' => [['Components', 'Комплект игры'], [
        ['15.1', 'bank-size', 'How much cash is in the starting bank?', 'Каков размер банка до выдачи стартовых денег?'],
        ['15.2', 'train-roster', 'Which train types and quantities are in the depot?', 'Какие типы поездов и в каком количестве есть в депо?'],
        ['15.3', 'tile-roster', 'Which track tiles are in the supply?', 'Какие тайлы путей есть в запасе?'],
        ['15.4', 'other-stock', 'Which other limited pieces are available?', 'Какие ещё компоненты есть в ограниченном количестве?'],
      ]],
      'other' => [['Variants and special rules', 'Варианты и особые правила'], [
        ['16', 'variants', 'Which variants and special rules does this game offer?', 'Какие варианты и особые правила есть у этой игры?'],
      ]],
    }.freeze
  end
end
