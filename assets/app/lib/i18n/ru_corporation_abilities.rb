# frozen_string_literal: true

module Lib
  module I18n
    RU_CORPORATION_ABILITIES = {
      'Token in English Channel for free' =>
        'Бесплатная станция в English Channel.',
      'Place one additional yellow tile for $40' =>
        'Можно дополнительно уложить один жёлтый тайл за $40.',
      'Buys and sells trains at face value only' =>
        'Покупает и продаёт поезда только по номиналу.',
      'Train limit: 4' =>
        'Лимит поездов — 4.',
      'Click to see details' =>
        'Показать подробности',
      'This is the Locomotive Firm Krauss & Co. private company. Every OR, first time a train is ' \
      'purchased from supply, this corporation pays revenue equal to 10% of the train\'s cost to its ' \
      'president and the stock price marker is moved right. If no train is purchased from supply in OR, ' \
      'no revenue is paid and the stock price marker is moved left. May not be sold to a corporation. ' \
      'May be sold to or purchased from the market. Never closes.' =>
        'Приватка Locomotive Firm Krauss & Co. За первую покупку поезда из депо в каждом операционном ' \
        'раунде президент получает 10% его стоимости, а курс движется вправо. Если никто не купил поезд из ' \
        'депо, выплаты нет и курс движется влево. Приватку можно покупать с рынка и продавать на рынок, но ' \
        'железнодорожная компания купить её не может. Никогда не закрывается.',
      'Builds in blue (B) hexes in yellow phase' =>
        'Строит в синих гексах B в жёлтой фазе.',
      'Builds in pink (P) hexes in yellow phase' =>
        'Строит в розовых гексах P в жёлтой фазе.',
      'IPO: last cert is double' =>
        'Последний сертификат в первичном предложении двойной.',
      'Builds in green (G) hexes in yellow phase' =>
        'Строит в зелёных гексах G в жёлтой фазе.',
      'May not be started until Saar floats' =>
        'Можно открыть только после запуска Saar.',
      'Two home stations (D18 and C21)' =>
        'Две домашние станции — D18 и C21.',
      'May not be started until HLB floats' =>
        'Можно открыть только после запуска HLB.',
      'IPO: 2nd and last certs are double' =>
        'Второй и последний сертификаты в первичном предложении двойные.',
      'IPO: 2nd and last cert are double' =>
        'Второй и последний сертификаты в первичном предложении двойные.',
      'Inter-corporation train buy/sell at face value only' =>
        'Компания покупает и продаёт поезда другим компаниям только по номиналу.',
      'Ames Brothers 20% Certificate (d)' =>
        'Сертификат Ames Brothers на 20% (d)',
      'Before phase 5, as a Stock Round action, P11 may be exchanged for the 20% certificate (the bank ' \
      'capitalizes UP according to its share value at the time of exchange) and then one or both of the ' \
      'shares may immediately be sold (if one share is sold, the cert is exchanged with a 10% cert from ' \
      'the bank pool). At phase 5, the exchange (and capitalization) happens automatically, but no ' \
      'immediate sale is allowed. If P11 is unsold in the initial auction, UP may issue the 20% cert or ' \
      'players may buy it even if other shares are in UP\'s treasury. If the 20% cert is in the bank ' \
      'pool, UP may not redeem it, and players may only buy it if it is the last available UP ' \
      'certificate. If the UP presidency is dumped on the holder of the 20% cert holder, they may choose ' \
      'to exchange the 20% cert or two 10% certs for the president\'s cert. If they don\'t have two 10% ' \
      'certs, and there are sufficient shares in the bank pool, they may immediately buy shares from the ' \
      'bank pool (at the price UP was when the previous president sold) until they have two 10% certs, ' \
      'and then exchange those for the president\'s certificate. Shares bought in that way effectively ' \
      'subtract from the number of shares sold by the previous president, which may reduce the number of ' \
      'net rows the UP stock price drops due to the previous president\'s sale.' =>
        'До фазы 5 игрок может действием фондового раунда обменять P11 на сертификат UP 20%. Банк ' \
        'капитализирует UP по текущему курсу. Сразу можно продать одну или обе акции. Для продажи одной ' \
        'сертификат меняется на 10% из рыночного пула. В фазе 5 обмен и капитализация обязательны, ' \
        'немедленная продажа запрещена. Если на стартовом аукционе P11 не купили, UP может выпустить ' \
        'сертификат 20%, а игроки могут купить его, даже если в казначействе UP есть другие акции. Из ' \
        'рыночного пула UP выкупить его не может, а игрокам он доступен только последним. Если ' \
        'президентство переходит владельцу этого сертификата, тот может отдать за президентский сертификат ' \
        '20% либо две акции по 10%. Если таких акций не хватает, он может сразу докупить недостающие из ' \
        'рыночного пула по курсу до продажи прежним президентом. Докупленные акции вычитаются из этой ' \
        'продажи при расчёте падения курса UP.',
      'Credit Mobilier' =>
        'Credit Mobilier',
      'After yellow track is laid by any Railroad Company in the Credit Mobilier region (row J and ' \
      'south, column 23 and west, outlined in brown) which either extends track west from Omaha or east ' \
      'from Ogden, UP shareholders are paid the total terrain costs of the hex as dividends, even if the ' \
      'track was laid by the Railroad Company for free via a private company ability. Credit Mobilier ' \
      'closes at phase 5, or when the Golden Spike bonus is collected, whichever comes first.' =>
        'Если любая дорога укладывает жёлтый путь в области Credit Mobilier (от ряда J к югу, от столбца ' \
        '23 к западу, коричневая граница) и продлевает пути на запад от Omaha или на восток от Ogden, ' \
        'акционеры UP получают дивиденды на сумму всей стоимости рельефа гекса. Это действует и при ' \
        'бесплатной укладке через приватку. Credit Mobilier закрывается с фазой 5 или при получении бонуса ' \
        'Golden Spike, смотря что раньше.',
      'Purple Home Hex' =>
        'Фиолетовый домашний гекс',
      'No other Railroad Company may run routes to Chadron (G27).' =>
        'Другие компании не могут проводить рейсы в Chadron (G27).',
      'Free Home Green Tile' =>
        'Бесплатный зелёный домашний тайл',
      'If M21 does not have a green tile when LNP starts, the green tile is immediately placed for free ' \
      '(skipping yellow if necessary) and does not count against LNP\'s track points.' =>
        'Если при запуске LNP в M21 ещё нет зелёного тайла, сразу уложите его бесплатно, при необходимости ' \
        'пропустив жёлтый. Очки строительства LNP не расходуются.',
      'If J6 does not have a green tile when OSL starts, the green tile is immediately placed for free ' \
      '(skipping yellow if necessary) and does not count against OSL\'s track points.' =>
        'Если при запуске OSL в J6 ещё нет зелёного тайла, сразу уложите его бесплатно, при необходимости ' \
        'пропустив жёлтый. Очки строительства OSL не расходуются.',
      'No other Railroad Company may run routes to Rapid City (C27).' =>
        'Другие компании не могут проводить рейсы в Rapid City (C27).',
      'Unavailable in SR before phase 4' =>
        'Акции недоступны в фондовом раунде до фазы 4.',
      'During phase 4 it is possible to buy its shares from the market for 120M. During each MR in phase ' \
      '4 the share holders and owners of minor 1 (20%), 3 (10%) and 5 (20%), will vote if AGV should ' \
      'form. If 50% vote yes, AGV will float, otherwise voting is repeated each MR until Phase 5 when ' \
      'AGV float automatically during the first MR.' =>
        'В фазе 4 акции можно покупать с рынка за 120 M. В каждом раунде слияний акционеры и владельцы ' \
        'минорок 1 (20%), 3 (10%) и 5 (20%) голосуют за образование AGV. При 50% голосов за AGV ' \
        'запускается. При недоборе голосов вопрос ставится снова в следующем раунде слияний. В первом ' \
        'таком раунде фазы 5 запуск обязателен.',
      'Unavailable in SR before phase 5' =>
        'Акции недоступны в фондовом раунде до фазы 5.',
      'During phase 5 it is possible to buy its shares from the market for 120M. During each MR in phase ' \
      '4 the share holders and owners of minor 2 (20%), 4 (20%) and HdSK (10%), will vote if HGK should ' \
      'form. If 50% vote yes, HGK will float, otherwise voting is repeated each MR until Phase 6 when ' \
      'HGK float automatically during the first MR.' =>
        'В фазе 5 акции можно покупать с рынка за 120 M. В раундах слияний акционеры и владельцы минорок 2 ' \
        '(20%), 4 (20%) и HdSK (10%) голосуют за образование HGK. При 50% голосов за HGK запускается. При ' \
        'недоборе голосуют снова в следующем раунде слияний. В первом таком раунде фазы 6 запуск ' \
        'обязателен.',
      'Becomes AGV\'s president certificate' =>
        'Обменивается на президентский сертификат AGV.',
      'During merge rounds in phase 4 this minor gives 20 votes on AGV formation. When AGV form this ' \
      'minor is exchanged for a 20% president certificate in AGV, while the treasury, token and train(s) ' \
      'of the minor are merged into AGV.' =>
        'В раундах слияний фазы 4 минорка даёт 20 голосов за образование AGV. При образовании AGV ' \
        'обменивается на её президентский сертификат 20%. Касса, станция и поезда минорки переходят AGV.',
      'May not redeem shares' =>
        'Компания не может выкупать собственные акции.',
      'Par Group - C' =>
        'Группа номинала C',
      'Par Group - B' =>
        'Группа номинала B',
      'Par Group - A' =>
        'Группа номинала A',
      'Pars @ $75(C) via DRG Silverton Branch' =>
        'Через DRG Silverton Branch открывается по $75 (группа C).',
      'Shares: 2P/2/2/1/1/1/1' =>
        'Сертификаты — 2П/2/2/1/1/1/1.',
      'Conversion tokens: 2' =>
        'Жетоны при преобразовании — 2.',
      'Receives 2 additional £50 tokens on the charter when converted to a 10-share corporation' =>
        'Два дополнительных жетона по £50 поступают на планшет при преобразовании в компанию с десятью ' \
        'акциями.',
      'May place a green tile in J25' =>
        'Можно уложить зелёный тайл в J25.',
      'May place a green tile in its home city (J25), instead of the usual yellow tile, even before ' \
      'green tiles are normally available' =>
        'В домашнем городе J25 можно уложить зелёный тайл вместо жёлтого, даже до открытия зелёных тайлов.',
      'May place a green tile in F5' =>
        'Можно уложить зелёный тайл в F5.',
      'May place a green tile in its home city (F5), instead of the usual yellow tile, even before green ' \
      'tiles are normally available' =>
        'В домашнем городе F5 можно уложить зелёный тайл вместо жёлтого, даже до открытия зелёных тайлов.',
      'May place a green tile in H19' =>
        'Можно уложить зелёный тайл в H19.',
      'May place a green tile in its home city (H19), instead of the usual yellow tile, even before ' \
      'green tiles are normally available' =>
        'В домашнем городе H19 можно уложить зелёный тайл вместо жёлтого, даже до открытия зелёных тайлов.',
      'Conversion tokens: 1' =>
        'Жетоны при преобразовании — 1.',
      'Receives 1 additional £50 token on the charter when converted to a 10-share corporation' =>
        'Дополнительный жетон за £50 поступает на планшет при преобразовании в компанию с десятью акциями.',
      'May place a green tile in J13' =>
        'Можно уложить зелёный тайл в J13.',
      'May place a green tile in its home city (J13), instead of the usual yellow tile, even before ' \
      'green tiles are normally available' =>
        'В домашнем городе J13 можно уложить зелёный тайл вместо жёлтого, даже до открытия зелёных тайлов.',
      'May place a green tile in A20' =>
        'Можно уложить зелёный тайл в A20.',
      'May place a green tile in its home city (A20), instead of the usual yellow tile, even before ' \
      'green tiles are normally available' =>
        'В домашнем городе A20 можно уложить зелёный тайл вместо жёлтого, даже до открытия зелёных тайлов.',
      'Double income from Tokorozawa (A81)' =>
        'Удвоенный доход от Tokorozawa (A81).',
      'Double income from Odawara (A91)' =>
        'Удвоенный доход от Odawara (A91).',
      'Double income from Hachioji (A87)' =>
        'Удвоенный доход от Hachioji (A87).',
      'Double income from D98 and H92' =>
        'Удвоенный доход от D98 и H92.',
      'Double income from Yokosuka (D98) and Haneda airport (H92)' =>
        'Удвоенный доход от Yokosuka (D98) и Haneda airport (H92).',
      'Double income from Narita (L84)' =>
        'Удвоенный доход от Narita (L84).',
      'Double income from Yamato (A95)' =>
        'Удвоенный доход от Yamato (A95).',
      'Double income from Tsukuba (L76)' =>
        'Удвоенный доход от Tsukuba (L76).',
      'Double income from Shiroi (L80)' =>
        'Удвоенный доход от Shiroi (L80).',
      'Double tile lay if H84 was tokened' =>
        'Две укладки после установки станции в H84.',
      'If Tobu places a token in Asakusa (H84), it may lay or upgrade a tile twice in each subsequent ' \
      'operating round. The same hex may be upgraded twice.' =>
        'Если Tobu поставит станцию в Asakusa (H84), в каждом следующем операционном раунде она может ' \
        'дважды строить или улучшать путь. Можно дважды улучшить один гекс.',
      '¥100 subsidy after laying town tiles' =>
        'Субсидия ¥100 после укладки тайла с посёлком.',
      'Gets a subsidy of ¥100 from the bank to treasury whenever it places a tile with a town' =>
        'Каждая укладка тайла с посёлком приносит в кассу ¥100 от банка.',
      'Additional tile lays after laying town tiles' =>
        'Дополнительные укладки за тайлы с посёлками.',
      'For each town tile it places, Tokyu may lay or upgrade one extra tile in the current operating ' \
      'round. Only one extra tile is received for a double town.' =>
        'За каждый тайл с посёлком, уложенный в этот операционный раунд, Tokyu может дополнительно уложить ' \
        'или улучшить один тайл. Двойной посёлок даёт только одну дополнительную укладку.',
      'Buy trains at 20% discount if A93 tokened' =>
        'Скидка 20% на поезда после установки станции в A93.',
      'If Tokyu places a token in Nagatsuda (A93), it may purchase trains from the bank or open market ' \
      'at a 20% discount.' =>
        'Поставив станцию в Nagatsuda (A93), Tokyu получает скидку 20% на поезда из банка или открытого ' \
        'рынка.',
      'Place "T" tiles for free' =>
        'Бесплатная укладка тайлов T.',
      'Place green and brown "T" tiles without terrain costs' =>
        'Зелёные и коричневые тайлы T укладываются без оплаты рельефа.',
      'Reserved $40/$100 Culver City (C4) token' =>
        'Зарезервированная станция в Culver City (C4) за $40/$100.',
      'Reserved $40 Alhambra (B9) token' =>
        'Зарезервированная станция в Alhambra (B9) за $40.',
      'Reserved $40/$100 Los Angeles (C6) token' =>
        'Зарезервированная станция в Los Angeles (C6) за $40/$100.',
      'Inter train buy/sell at face value' =>
        'Между компаниями поезда продаются по номиналу.',
      '+1 train limit' =>
        'Лимит поездов на один больше.',
      'Unavailable in SR before phase 3½' =>
        'Акции недоступны в фондовом раунде до фазы 3½.',
      'Cannot be merged into NdM' =>
        'Не может войти в NdM.',
      'Two double (20%) certificates' =>
        'Два двойных сертификата (20%)',
      'The first two (non-president) shares sold from IPO are double (20%) certificates' =>
        'Первые два сертификата после президентского, проданные из первичного предложения, дают по 20%.',
      'Two home stations (Köln & Krefeld)' =>
        'Две домашние станции — Köln и Krefeld.',
      'Special par/float rules' =>
        'Особые правила номинала и запуска',
      'When the president\'s share is acquired (via private No. 6) three 10% shares are moved from IPO to ' \
      'the Market, and the initial par value of the 3 shares will be paid to RhE\'s treasury as soon as ' \
      'there is a track link from Köln to Aachen via Düren. RhE floats directly, and the starting ' \
      'treasury is the winning bid for private 6. Note! RhE can only be parred at 70, 75, or 80.' =>
        'Когда игрок приобретает президентский сертификат через приватку №6, три акции по 10% переводятся ' \
        'из первичного предложения на рынок. RhE сразу запускается с кассой, равной выигравшей ставке за ' \
        '№6. Когда появится соединение Köln с Aachen через Düren, в кассу поступят номиналы всех трёх ' \
        'акций. Допустимый номинал RhE — 70, 75 или 80.',
      'Exchange for BK share' =>
        'Обмен на акцию BK.',
      'Exchange for MS share' =>
        'Обмен на акцию MS.',
      'Exchange for CL share' =>
        'Обмен на акцию CL.',
      'Exchange for SB share' =>
        'Обмен на акцию SB.',
      'Collects extra-tile and terrain costs' =>
        'Получает плату за дополнительные укладки и рельеф.',
      'Every $20 extra yellow tile cost and every terrain cost is paid here; the Bank pays any amount ' \
      'waived by a Minor Company Ability. Immediately before each Merger Round the money is divided ' \
      'equally among the players, with any remainder staying here. Closes at Phase 4, returning its ' \
      'money to the Bank.' =>
        'Сюда поступают $20 за каждую дополнительную укладку жёлтого тайла и все платежи за рельеф. Суммы, ' \
        'от которых освобождает свойство минорки, платит банк. Перед каждым раундом слияний деньги делят ' \
        'поровну между игроками, остаток сохраняется в кассе. В фазе 4 компания закрывается и возвращает ' \
        'деньги банку.',
      'Exchangeable for 5% PR' =>
        'Обмен на 5% PR',
      'Exchangeable for a 5% share of the Preußische Eisenbahn after it floats' =>
        'После запуска Preußische Eisenbahn можно обменять на 5% её акций.',
      'Exchangeable for the PR director' =>
        'Обмен на президентский сертификат PR',
      'Exchangeable for the director share of the Preußische Eisenbahn after the first 4T is sold' =>
        'После продажи первого поезда 4 можно обменять на президентский сертификат Preußische Eisenbahn.',
      'Exchangeable for 10% PR' =>
        'Обмен на 10% PR',
      'Exchangeable for a 10% share of the Preußische Eisenbahn after it floats' =>
        'После запуска Preußische Eisenbahn можно обменять на 10% её акций.',
      'L10 discount on mountain terrain costs' =>
        'Скидка L10 на рельеф в горах.',
      'When merged into a major, the bank pays cash into the major\'s treasury equal to the major\'s ' \
      'current share value at the time of merger. The cash is never part of the minor\'s own treasury.' =>
        'При поглощении минорки банк пополняет кассу мажора на сумму текущего биржевого курса мажора. Эта ' \
        'выплата не проходит через кассу минорки.',
      'All track upgrades cost only 1 tile point, including tiles with towns — but not cities, grand ' \
      'cities, or metropolises.' =>
        'Каждое улучшение пути стоит одно очко строительства, в том числе в посёлках. В городах, крупных ' \
        'городах и метрополиях скидки нет.',
      'At the start of each OR, the president may choose this minor\'s or its acquiring major\'s operating ' \
      'position: first, last, or normal within its operating group. The choice is announced before any ' \
      'RR operates that OR.' =>
        'До начала работы первой дороги президент выбирает для минорки или поглотившего мажора место в ' \
        'своей группе — первое, последнее или обычное. Выбор делается заново каждый операционный раунд.',
      'Terrain discount: 33% off blue (water/coast, river and lake) construction costs. Track-rights ' \
      'zone discount: 20% off construction within Spain/Portugal, Italy, Sweden/Norway/Denmark or Russia ' \
      'when the RR has track rights there. When both apply, they combine to give a 50% discount. Round ' \
      'the final construction cost down to whole pounds. Each OR, 1 extra tile point for a yellow lay on ' \
      'blue terrain, including 1 point toward a metropolis.' =>
        'На синем рельефе (вода, побережье, реки и озёра) скидка на строительство 33%. В зонах ' \
        'Spain/Portugal, Italy, Sweden/Norway/Denmark и Russia при наличии прав на строительство в этой ' \
        'зоне действует скидка 20%. Вместе скидки составляют 50%. Окончательную цену округляйте вниз до ' \
        'целого фунта. Каждый операционный раунд даётся одно дополнительное очко на жёлтую укладку на этом ' \
        'рельефе, в том числе в счёт строительства в метрополии.',
      'Terrain discount: 33% off green (mountain, hill and rough) construction costs. Track-rights zone ' \
      'discount: 20% off construction within Spain/Portugal, Italy, Sweden/Norway/Denmark or Russia when ' \
      'the RR has track rights there. When both apply, they combine to give a 50% discount. Round the ' \
      'final construction cost down to whole pounds. Each OR, 1 extra tile point for a yellow lay on ' \
      'green terrain, including 1 point toward a metropolis.' =>
        'На зелёном рельефе (горы, холмы и пересечённая местность) скидка на строительство 33%. В зонах ' \
        'Spain/Portugal, Italy, Sweden/Norway/Denmark и Russia при наличии прав на строительство в этой ' \
        'зоне действует скидка 20%. Вместе скидки составляют 50%. Окончательную цену округляйте вниз до ' \
        'целого фунта. Каждый операционный раунд даётся одно дополнительное очко на жёлтую укладку на этом ' \
        'рельефе, в том числе в счёт строительства в метрополии.',
      'Receives 2 extra tile points to use during its lay track step every OR.' =>
        'На шаге строительства каждого операционного раунда получает два дополнительных очка укладки.',
      'Reduces the number of sea zones that count towards trains\' city limits by 1 during Train Phases ' \
      '1–6, and by 2 during Train Phases 7–8.' =>
        'В фазах поездов 1–6 при подсчёте городов поезда исключается одна морская зона, в фазах 7–8 — две.',
      '10% discount on the purchase price of all trains (including Pullman cars). Minor M still receives ' \
      'the full £15 royalty on Pullman purchases even when this discount applies.' =>
        'Скидка 10% на покупку всех поездов и вагонов Pullman. За проданный Pullman минорка M по-прежнему ' \
        'получает полное вознаграждение £15.',
      '+1+1 marker: assigned to one train at the start of the run trains step each OR. Increases that ' \
      'train\'s city limit and town count each by 1 (e.g. a 2+2 runs as a 3+3). For D trains, the extra ' \
      'city does not double. Does not affect Pullman car revenue calculation.' =>
        'В начале рейсов каждого операционного раунда назначьте жетон +1+1 одному поезду. Он может ' \
        'посетить ещё один город и один посёлок. Например, 2+2 ходит как 3+3. У D дополнительный город не ' \
        'удваивается. Жетон не влияет на доход вагона Pullman.',
      'Owns 10 Pullman cars. Receives one free Pullman at the start of Train Phase 4. Other RRs may ' \
      'purchase a Pullman for £150; bank pays £15 royalty to Minor M or its owning major (no royalty if ' \
      'purchased from the Open Market). Minor J\'s 10% discount applies to the price but not to the ' \
      'royalty.' =>
        'Владеет десятью вагонами Pullman. В начале фазы поездов 4 получает один Pullman бесплатно. Другие ' \
        'дороги могут купить Pullman за £150. Банк платит минорке M или поглотившему мажору £15, кроме ' \
        'продаж с открытого рынка. Скидка минорки J 10% уменьшает цену, но не это вознаграждение.',
      'Tile Lay Blocked by GV' =>
        'Строительство блокирует GV.',
      'Tile Lay Blocked by SOO' =>
        'Строительство блокирует SOO.',
      'Tile Lay Blocked by GP' =>
        'Строительство блокирует GP.',
      '10% discount on trains' =>
        'Скидка 10% на поезда.',
      'Delivers goods to towns and cities.' =>
        'Доставляет грузы в посёлки и города.',
      'Token Quincy (H4) for $40/$80.' =>
        'Станция в Quincy (H4) за $40/$80.',
      'May place token in Quincy (H4) for $40 if connected, $80 otherwise.' =>
        'Можно поставить станцию в Quincy (H4) за $40 при соединении с сетью или за $80 без соединения.',
      'Token Kansas City (C7) for $40/$80.' =>
        'Станция в Kansas City (C7) за $40/$80.',
      'May place token in Kansas City (C7) for $40 if connected, $80 otherwise.' =>
        'Можно поставить станцию в Kansas City (C7) за $40 при соединении с сетью или за $80 без ' \
        'соединения.',
      'Token Sedalia (E9) for $40/$80.' =>
        'Станция в Sedalia (E9) за $40/$80.',
      'May place token in Sedalia (E9) for $40 if connected, $80 otherwise.' =>
        'Можно поставить станцию в Sedalia (E9) за $40 при соединении с сетью или за $80 без соединения.',
      'Token Pleasant Hill (D8) for $40/$80.' =>
        'Станция в Pleasant Hill (D8) за $40/$80.',
      'May place token in Pleasant Hill (D8) for $40 if connected, $80 otherwise.' =>
        'Можно поставить станцию в Pleasant Hill (D8) за $40 при соединении с сетью или за $80 без ' \
        'соединения.',
      'Token Jefferson City (G9) for $40/$80.' =>
        'Станция в Jefferson City (G9) за $40/$80.',
      'May place token in Jefferson City (G9) for $40 if connected, $80 otherwise.' =>
        'Можно поставить станцию в Jefferson City (G9) за $40 при соединении с сетью или за $80 без ' \
        'соединения.',
      'Token Springfield (E13) for $40/$80.' =>
        'Станция в Springfield (E13) за $40/$80.',
      'May place token in Springfield (E13) for $40 if connected, $80 otherwise.' =>
        'Можно поставить станцию в Springfield (E13) за $40 при соединении с сетью или за $80 без ' \
        'соединения.',
      'Token St. Louis (J8) for $40/$80.' =>
        'Станция в St. Louis (J8) за $40/$80.',
      'May place token in St. Louis (J8) for $40 if connected, $80 otherwise.' =>
        'Можно поставить станцию в St. Louis (J8) за $40 при соединении с сетью или за $80 без соединения.',
    }.freeze
  end
end
