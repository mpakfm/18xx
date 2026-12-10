# frozen_string_literal: true

# backtick_javascript: true

require 'lib/storage'
require 'lib/i18n/ru'
require 'lib/i18n/ru_18_usa'

module Lib
  module I18n
    def russian?
      store&.dig(:ui_language) == 'ru'
    end

    def t(label, **values)
      return label unless label.is_a?(String)

      text = russian? ? RU.fetch(label, label) : label
      return text if values.empty?

      text.gsub(/%\{(\w+)\}/) { values.fetch(Regexp.last_match(1).to_sym).to_s }
    end

    def step_label(label)
      return label unless russian? && label.is_a?(String)

      localized = Ru18USA.label(label) if @game && @game.class.respond_to?(:title) && @game.class.title == '18USA'
      return localized if localized

      case label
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

    def company_description(company)
      return company.desc unless russian? && @game.class.title == '18USA'

      Ru18USA.description(company)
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
