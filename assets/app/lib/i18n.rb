# frozen_string_literal: true

# backtick_javascript: true

require 'lib/storage'
require 'lib/i18n/ru'
require 'lib/i18n/ru_corporation_abilities'
require 'lib/i18n/ru_18_usa'
require 'lib/i18n/ru_1817'
require 'lib/i18n/ru_1817_na'
require 'lib/i18n/ru_1817_wo'
require 'lib/i18n/ru_1822_pnw'
require 'lib/i18n/ru_1822'
require 'lib/i18n/ru_1822_mx'
require 'lib/i18n/ru_1862'
require 'lib/i18n/ru_1825'
require 'lib/i18n/ru_1828'
require 'lib/i18n/ru_1836_jr30'
require 'lib/i18n/ru_1836_jr56'
require 'lib/i18n/ru_1837'
require 'lib/i18n/ru_1840'
require 'lib/i18n/ru_1841'
require 'lib/i18n/ru_1844'
require 'lib/i18n/ru_1847_ae'
require 'lib/i18n/ru_1848'
require 'lib/i18n/ru_1849_boot'
require 'lib/i18n/ru_1850_jr'
require 'lib/i18n/ru_1856'
require 'lib/i18n/ru_1858'
require 'lib/i18n/ru_1860'
require 'lib/i18n/ru_1861'
require 'lib/i18n/ru_1867'
require 'lib/i18n/ru_1868_wy'
require 'lib/i18n/ru_1870'
require 'lib/i18n/ru_1877_st'
require 'lib/i18n/ru_1880'
require 'lib/i18n/ru_1882'
require 'lib/i18n/ru_1889'
require 'lib/i18n/ru_1893'
require 'lib/i18n/ru_1894'
require 'lib/i18n/ru_18_al'
require 'lib/i18n/ru_18_ardennes'
require 'lib/i18n/ru_18_chesapeake'
require 'lib/i18n/ru_18_co'
require 'lib/i18n/ru_18_cz'
require 'lib/i18n/ru_18_eu'
require 'lib/i18n/ru_18_fl'
require 'lib/i18n/ru_18_ga'
require 'lib/i18n/ru_18_gb'
require 'lib/i18n/ru_18_hiawatha'
require 'lib/i18n/ru_18_ireland'
require 'lib/i18n/ru_18_jpt'
require 'lib/i18n/ru_18_la'
require 'lib/i18n/ru_18_mag'
require 'lib/i18n/ru_18_mex'
require 'lib/i18n/ru_18_ms'
require 'lib/i18n/ru_18_neb'
require 'lib/i18n/ru_18_new_england'
require 'lib/i18n/ru_18_nl'
require 'lib/i18n/ru_18_ny'
require 'lib/i18n/ru_18_rhl'
require 'lib/i18n/ru_18_sj'
require 'lib/i18n/ru_18_texas'
require 'lib/i18n/ru_18_tn'
require 'lib/i18n/ru_18_va'
require 'lib/i18n/ru_18_zoo'
require 'lib/i18n/ru_21_moon'
require 'lib/i18n/ru_1873'
require 'lib/i18n/ru_rolling_stock'
require 'lib/i18n/ru_steam_over_holland'
require 'lib/i18n/ru_1822ca'
require 'lib/i18n/ru_1824'
require 'lib/i18n/ru_1850'
require 'lib/i18n/ru_1864'
require 'lib/i18n/ru_18esp'
require 'lib/i18n/ru_1804'
require 'lib/i18n/ru_1835'
require 'lib/i18n/ru_1880romania'
require 'lib/i18n/ru_18india'
require 'lib/i18n/ru_1812'
require 'lib/i18n/ru_1832'
require 'lib/i18n/ru_1833ne'
require 'lib/i18n/ru_1862uscanada'
require 'lib/i18n/ru_18africa'
require 'lib/i18n/ru_18cuba'
require 'lib/i18n/ru_18oe'
require 'lib/i18n/ru_18pa'
require 'lib/i18n/ru_2038'
require 'lib/i18n/ru_frost1831'
require 'lib/i18n/ru_1877venezuela'
require 'lib/i18n/ru_1888'
require 'lib/i18n/ru_18carolinas'
require 'lib/i18n/ru_18de'
require 'lib/i18n/ru_18mt'
require 'lib/i18n/ru_1822africa'
require 'lib/i18n/ru_1858ch'
require 'lib/i18n/ru_1866'
require 'lib/i18n/ru_18norway'
require 'lib/i18n/ru_18royalgorge'
require 'lib/i18n/ru_18tokaido'
require 'lib/i18n/ru_18uruguay'
require 'lib/i18n/ru_system18'
require 'lib/i18n/ru_1852missouri'
require 'lib/i18n/ru_1858india'
require 'lib/i18n/ru_18junta'
require 'lib/i18n/ru_1871pei'
require 'lib/i18n/ru_18christmaseve'
require 'lib/i18n/ru_1830'
require 'lib/i18n/ru_1846'
require 'lib/i18n/ru_1849'

module Lib
  module I18n
    GAME_DICTIONARIES = {
      '1817' => Ru1817,
      '1817NA' => Ru1817NA,
      '1817WO' => Ru1817WO,
      '18USA' => Ru18USA,
      '1822' => Ru1822,
      '1822MX' => Ru1822MX,
      '1822PNW' => Ru1822PNW,
      '1862' => Ru1862,
      '1825' => Ru1825,
      '1828.Games' => Ru1828,
      '1836Jr30' => Ru1836Jr30,
      '1836Jr56' => Ru1836Jr56,
      '1837' => Ru1837,
      '1840' => Ru1840,
      '1841' => Ru1841,
      '1844' => Ru1844,
      '1847 AE' => Ru1847AE,
      '1848' => Ru1848,
      '1849: Kingdom of the Two Sicilies' => Ru1849Boot,
      '1850Jr' => Ru1850Jr,
      '1856' => Ru1856,
      '1858' => Ru1858,
      '1860' => Ru1860,
      '1861' => Ru1861,
      '1867' => Ru1867,
      '1868 Wyoming' => Ru1868WY,
      '1870' => Ru1870,
      '1877: Stockholm Tramways' => Ru1877ST,
      '1880' => Ru1880,
      '1882' => Ru1882,
      '1889' => Ru1889,
      '1893' => Ru1893,
      '1894' => Ru1894,
      '18AL' => Ru18AL,
      '18Ardennes' => Ru18Ardennes,
      '18Chesapeake' => Ru18Chesapeake,
      '18CO' => Ru18CO,
      '18CZ' => Ru18CZ,
      '18EU' => Ru18EU,
      '18FL' => Ru18FL,
      '18GA' => Ru18GA,
      '18GB' => Ru18GB,
      '18 Hiawatha' => Ru18Hiawatha,
      '18Ireland' => Ru18Ireland,
      '18JP-T' => Ru18JPT,
      '18 Los Angeles 2' => Ru18LA2,
      '18Mag' => Ru18Mag,
      '18MEX' => Ru18MEX,
      '18MS' => Ru18MS,
      '18Neb' => Ru18Neb,
      '18NewEngland' => Ru18NewEngland,
      '18NL' => Ru18NL,
      '18NY' => Ru18NY,
      '18Rhl' => Ru18Rhl,
      '18SJ' => Ru18SJ,
      '18Texas' => Ru18Texas,
      '18TN' => Ru18TN,
      '18VA' => Ru18VA,
      '18ZOO' => Ru18ZOO,
      '21Moon' => Ru21Moon,
      'Harzbahn 1873' => Ru1873,
      'Rolling Stock' => RuRollingStock,
      'Steam Over Holland' => RuSOH,
      '1822CA' => Ru1822CA,
      '1824' => Ru1824,
      '1850' => Ru1850,
      '1864: Forty-Niner' => Ru1864,
      '18ESP' => Ru18ESP,
      '1804' => Ru1804,
      '1835' => Ru1835,
      '1880 Romania' => Ru1880Romania,
      '18 India' => Ru18India,
      '1812' => Ru1812,
      '1832' => Ru1832,
      '1833NE' => Ru1833NE,
      '1862UsaCanada' => Ru1862USCanada,
      '18Africa' => Ru18Africa,
      '18Cuba' => Ru18Cuba,
      '18OE' => Ru18OE,
      '18PA' => Ru18PA,
      '2038' => Ru2038,
      'Frost 1831' => RuFrost1831,
      '1877: Venezuela' => Ru1877Venezuela,
      '1888' => Ru1888,
      '18Carolinas' => Ru18Carolinas,
      '18DE' => Ru18DE,
      '18MT: Big Sky Barons' => Ru18MT,
      '1822Africa' => Ru1822Africa,
      '1858Switzerland' => Ru1858CH,
      '1866' => Ru1866,
      '18Norway' => Ru18Norway,
      '18RoyalGorge' => Ru18RoyalGorge,
      '18Tokaido' => Ru18Tokaido,
      '18Uruguay' => Ru18Uruguay,
      'System18' => RuSystem18,
      '1852: Missouri' => Ru1852Missouri,
      '1858India' => Ru1858India,
      '18Junta' => Ru18Junta,
      'The Old Prince 1871' => Ru1871PEI,
      'Uncle Lachlan\'s 18 Christmas Eve' => Ru18ChristmasEve,
      '1830' => Ru1830,
      '1846' => Ru1846,
      '1849' => Ru1849,
    }.freeze

    VARIANT_DICTIONARIES = {
      '1822NRS' => Ru1822,
      '1822MRS' => Ru1822,
      '1822PNW Short Scenario' => Ru1822PNW,
      '1822PNW SRS' => Ru1822PNW,
      '1846 2p Variant' => Ru1846,
      '1862 Solo' => Ru1862,
      '18Chesapeake: Off the Rails' => Ru18Chesapeake,
      '18NewEngland 2: Northern States' => Ru18NewEngland,
      '18NY 1st Edition' => Ru18NY,
      'Rolling Stock Stars' => RuRollingStock,
      '18OE UK-France Scenario' => Ru18OE,
      '1824 Cisleithania' => Ru1824,
      '1822CA ERS' => Ru1822CA,
      '1822CA WRS' => Ru1822CA,
      '18ZOO - Map A' => Ru18ZOO,
      '18ZOO - Map B' => Ru18ZOO,
      '18ZOO - Map C' => Ru18ZOO,
      '18ZOO - Map D' => Ru18ZOO,
      '18ZOO - Map E' => Ru18ZOO,
      '18ZOO - Map F' => Ru18ZOO,
      '18 Los Angeles' => Ru18LA,
    }.freeze

    def game_dictionary(title = nil)
      title ||= @game.class.title if @game && @game.class.respond_to?(:title)
      GAME_DICTIONARIES[title] || VARIANT_DICTIONARIES[title]
    end

    def russian?
      store&.dig(:ui_language) == 'ru'
    end

    def t(label, **values)
      return label unless label.is_a?(String)

      text = russian? ? RU.fetch(label, label) : label
      return text if values.empty?

      text.gsub(/%\{(\w+)\}/) { values.fetch(Regexp.last_match(1).to_sym).to_s }
    end

    def step_label(label, title: nil)
      return label unless russian? && label.is_a?(String)

      localized = game_dictionary(title)&.label(label)
      return localized if localized

      exact = RU[label.strip]
      return exact if exact

      case label
      when /\ADividend per share\. Range: From (.+?) to (.+?)\. Issued shares: (\d+)\. (Market Cap|Stars on share price): (.+)\z/
        minimum, maximum, issued, metric, value = Regexp.last_match.captures
        name = metric == 'Market Cap' ? 'Капитализация' : 'Звёзды на клетке курса'
        "Дивиденды на акцию — от #{minimum} до #{maximum}. Акций в обращении — #{issued}. #{name} — #{value}."
      when /\AChoose dividend paid to shareholders out of revenue, between (.+?) and (.+?)\. Excess revenue is paid to corporation treasury\.\z/
        "Выберите выплату акционерам от #{Regexp.last_match(1)} до #{Regexp.last_match(2)}. Остаток выручки поступает в кассу компании."
      when /\ASelect dividend per share to distribute to shareholders, between (.+?) and (.+?)\.\z/
        "Выберите дивиденд на акцию от #{Regexp.last_match(1)} до #{Regexp.last_match(2)}."
      when /\AReplace Foreign Investor (.+?) token with (.+?) token\?\s*\z/
        "Заменить жетон иностранного инвестора #{Regexp.last_match(1)} жетоном #{Regexp.last_match(2)}?"
      when /\APayoff loans \(Player cash: (.+)\)\z/
        "Погасить займы (деньги игрока — #{Regexp.last_match(1)})"
      when /\AChoose token to remove in hexes with multiple tokens, and then remove tokens to drop below limit of (\d+) tokens\z/
        "Уберите лишние жетоны из гексов с несколькими станциями, затем сократите общее число жетонов до #{Regexp.last_match(1)}."
      when /\A(Pass|Done|Skip) \(([^)]+)\)\z/
        verb, step = Regexp.last_match.captures
        t("#{verb} (%{step})", step: t(step))
      when /\APass on (.+)\z/
        t('Pass on %{company}', company: Regexp.last_match(1))
      when /\AInterest if (\d+) more loans? (taken|repaid)\z/
        count, change = Regexp.last_match.captures
        t("Interest if %{count} more loans #{change}", count: count)
      else
        t(label)
      end
    end

    def corporation_ability_text(text)
      return text unless russian? && text.is_a?(String)

      RU_CORPORATION_ABILITIES[text] || step_label(text)
    end

    def company_display_name(company)
      dictionary = game_dictionary if russian?
      dictionary&.respond_to?(:company_name) ? dictionary.company_name(company) : company.name
    end

    def company_description(company)
      return company.desc unless russian?

      game_dictionary&.description(company) || company.desc
    end

    def self.storage_key(user)
      "ui_language_#{user&.dig('id') || 'guest'}"
    end

    def self.preferred(user)
      saved = Lib::Storage[storage_key(user)]
      return saved if %w[en ru].include?(saved)

      `typeof navigator !== 'undefined' && /^ru(?:-|$)/i.test(navigator.language || '')` ? 'ru' : 'en'
    end
  end
end
