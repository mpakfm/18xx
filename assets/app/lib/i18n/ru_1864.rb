# frozen_string_literal: true

require 'lib/i18n/ru_game_text'

module Lib
  module I18n
    Ru1864 = RuGameText.new(
      cards: {
        'EA1' => 'Компания начинает с поездом 2 и платит за него $100 при запуске.',
        'CE1' => 'Компания строит без платы за рельеф. Банк выплачивает полную стоимость рельефа Crédit Mobilier.',
        'DT1' => 'Два поезда этой компании могут пройти по одним и тем же путям на части или на всём протяжении маршрутов.',
        'PC1' => 'Компания начинает с вагоном Pullman. Один поезд может посетить ещё две малые станции сверх лимита остановок. Другая компания может купить вагон не дешевле $1.',
        'CL1' => 'Компания может держать на один поезд больше текущего лимита.',
        'CL2' => 'Компания может держать на один поезд больше текущего лимита.',
        'GS1' => 'В начале каждого операционного раунда банк платит $20 в кассу компании.',
        'GS2' => 'В начале каждого операционного раунда банк платит $20 в кассу компании.',
        'TB1' => 'Дополнительная укладка бесплатна для компании. Банк платит $20 компании Crédit Mobilier.',
        'TB2' => 'Дополнительная укладка бесплатна для компании. Банк платит $20 компании Crédit Mobilier.',
        'LC1' => 'Поставьте маркер +$10 на одну свою станцию. Этот город приносит на $10 больше. Поезда 2+2 и 5+5E удваивают прибавку.',
        'LC2' => 'Поставьте маркер +$10 на одну свою станцию. Этот город приносит на $10 больше. Поезда 2+2 и 5+5E удваивают прибавку.',
        'AI1' => 'Компания начинает с дополнительными $60 в кассе.',
        'AI2' => 'Компания начинает с дополнительными $60 в кассе.',
        'US1' => 'Дополнительный жетон станции. Установка стоит $10 за гекс расстояния. В фазе 6 жетон убирают.',
        'CS1' => 'Дополнительный жетон станции. Установка стоит $10 за гекс расстояния. В фазе 6 жетон убирают.',
      },
      labels: {
        'Green Minors become available' => 'Открываются зелёные минорки.',
        'Majors can be started' => 'Можно открывать крупные компании.',
        'Minors cannot start' => 'Открывать минорки больше нельзя.',
        'Train trade in allowed' => 'Обмен поездов',
        'Trains can be traded in for 50% towards Phase 8 trains' => 'При покупке поезда фазы 8 можно сдать старый поезд и зачесть 50% его стоимости.',
        'Minors are regionalized' => 'Минорки переходят под региональное управление',
        'Trainless Regionalization' => 'Региональное управление без поезда',
        'Operating trainless minors are regionalized, operating trainless majors may regionalize' => 'Действующие минорки без поезда переходят под региональное управление. Для действующих мажоров без поезда этот переход добровольный.',
        'Union Pacific operates' => 'Рейсы Union Pacific',
        'The Union Pacific begins running trains from its consist card in the next Operating Round' => 'Со следующего операционного раунда Union Pacific водит поезда со своей карты состава.',
        'Crédit Mobilier closes' => 'Закрытие Crédit Mobilier',
        'The Crédit Mobilier Company ceases operations and returns its money to the Bank' => 'Компания прекращает работу и возвращает деньги в банк.',
        'Tunnels open' => 'Открытие тоннелей',
        'The Moffat Tunnel and Lucin Cutoff through-routes become available' => 'Открываются сквозные пути через Moffat Tunnel и Lucin Cutoff.',
        'Minor abilities removed' => 'Отмена свойств минорок',
        'Minor Company Ability cards, and any Union/Central Station tokens, are removed' => 'Убираются карты особых свойств минорок и жетоны станций Union и Central.',
        'Union Pacific shares purchasable' => 'Открытие продажи акций Union Pacific',
        'Union Pacific IPO shares may be bought in Stock Rounds' => 'В фондовых раундах можно покупать акции Union Pacific из первичного предложения.',
        'The Union Pacific runs the trains on its consist card and pays a full dividend' => 'Union Pacific водит поезда со своей карты состава и выплачивает доход полностью.',
        'Train Export' => 'Экспорт поездов',
        'At the end of each OR the next available train is exported and removed from the game' => 'В конце каждого операционного раунда следующий доступный поезд уходит из игры.',
        'No ownership limit' => 'Без ограничения доли',
        'Players may buy shares beyond 60% (70% with 2 players) of a major company' => 'Можно покупать акции мажора сверх 60%, а при игре вдвоём — сверх 70%.',
        'Deregulation' => 'Отмена лимита поездов',
        'During the final three Operating Rounds there is no train limit' => 'В последние три операционных раунда лимита поездов нет.',
        'Train Trade-in' => 'Зачёт старого поезда',
        'In Phase 8, Major Companies may exchange a train to get a 50% discount of its face value on another train' => 'В фазе 8 мажор может сдать поезд и получить скидку на другой поезд в размере 50% номинала сданного.',
        'No Pre-determined Starting Locations' => 'Выбор домашних станций',
        'Minor Companies have no home locations; the player starting the auction for a Minor Company chooses its location' => 'Игрок, открывший торги за минорку, сам выбирает ей домашний гекс.',
        'Open UP consists' => 'Открытые составы UP',
        'All five Union Pacific train consist cards are revealed at the start of the game, rather than at the start of each phase' => 'Все пять карт составов Union Pacific открываются в начале партии.',
      },
    )
  end
end
