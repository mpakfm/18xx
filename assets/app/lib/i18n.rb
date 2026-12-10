# frozen_string_literal: true

# backtick_javascript: true

require 'lib/storage'
require 'lib/i18n/ru'

module Lib
  module I18n
    def t(label, **values)
      return label unless label.is_a?(String)

      text = store[:ui_language] == 'ru' ? RU.fetch(label, label) : label
      return text if values.empty?

      text.gsub(/%\{(\w+)\}/) { values.fetch(Regexp.last_match(1).to_sym).to_s }
    end

    def step_label(label)
      return label unless store[:ui_language] == 'ru' && label.is_a?(String)

      case label
      when /\A(Pass|Done|Skip) \(([^)]+)\)\z/
        verb, step = Regexp.last_match.captures
        t("#{verb} (%{step})", step: t(step))
      when /\AInterest if (\d+) more loans? (taken|repaid)\z/
        count, change = Regexp.last_match.captures
        t("Interest if %{count} more loans #{change}", count: count)
      else
        t(label)
      end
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
