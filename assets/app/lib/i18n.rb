# frozen_string_literal: true

require 'lib/storage'
require 'lib/i18n/ru'

module Lib
  module I18n
    def t(label, **values)
      text = store[:ui_language] == 'ru' ? RU.fetch(label, label) : label
      return text if values.empty?

      text.gsub(/%\{(\w+)\}/) { values.fetch(Regexp.last_match(1).to_sym).to_s }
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
