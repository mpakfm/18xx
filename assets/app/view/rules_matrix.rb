# frozen_string_literal: true

# backtick_javascript: true

require 'lib/i18n'
require 'lib/params'
require 'lib/rules_matrix'

module View
  class RulesMatrix < Snabberb::Component
    include Lib::I18n
    include Lib::RulesMatrix

    needs :app_route, store: true

    def render
      @params = Lib::Params::URLSearchParams.new(@app_route.partition('?').last)
      @single = GAMES.keys.find { |game| game == @params['game'] }
      @games = GAMES.keys & @params['games'].to_s.split(',')
      @games = GAMES.keys if @games.empty?
      @columns = @single ? [@single] : @games
      @ids = QUESTIONS.map(&:id) & @params['questions'].to_s.split(',')
      @query = @params['q'].to_s
      @diff = @params['diff'] == '1'
      rows = QUESTIONS.select { |question| visible?(question) }

      h('main.rules-matrix', [
        h(:h1, t('Rules comparison')),
        h('div.rm-modes', [
          toggle(t('Compare games'), !@single) { change('game' => nil) },
          toggle(t('One game'), !!@single) { change('game' => @single || @games.first) },
        ]),
        h('div.rm-games', GAMES.keys.map { |game| game_button(game) }),
        h('div.rm-tools', [search_box, question_picker, difference_switch].compact),
        h('div.rm-count', [
          h(:span, { attrs: { 'aria-live': 'polite' } }, "#{t('Questions shown')}: #{rows.size}"),
          reset_button,
        ].compact),
        *result_groups(rows),
      ])
    end

    def localized(pair)
      pair[russian? ? 1 : 0]
    end

    def toggle(text, pressed, disabled: false, &click)
      h(:button, { attrs: { type: 'button', 'aria-pressed': pressed.to_s, disabled: disabled }, on: { click: click } }, text)
    end

    def game_button(game)
      active = @columns.include?(game)
      toggle(game, active, disabled: !@single && active && @games.one?) do
        if @single
          change('game' => game)
        else
          toggle_item('games', @games, game)
        end
      end
    end

    def toggle_item(key, selected, item)
      values = selected.include?(item) ? selected - [item] : selected + [item]
      change(key => values.join(','))
    end

    def change(changes, replace = false)
      changes.each { |key, value| @params[key] = value }
      query = @params.to_query_string
      path = query.empty? ? '/rules' : "/rules?#{query}"
      return if path == @app_route

      # Typing a search term should not add one browser history entry per letter.
      `window.history.replaceState(window.history.state, '', #{path})` if replace
      store(:app_route, path)
    end

    def search_box
      h('label.rm-search', [
        h(:span, t('Find a question')),
        h('input#rules-search', {
          attrs: { type: 'search', placeholder: t('Search, e.g. half pay or P27') },
          props: { value: @query },
          on: { input: ->(event) { change({ 'q' => `event.target.value` }, true) } },
        }),
      ])
    end

    def question_picker
      h('details.rm-picker', [
        h(:summary, @ids.empty? ? t('Choose questions') : "#{t('Choose questions')} (#{@ids.size})"),
        h('div.rm-options', [
          h(:button, { attrs: { type: 'button' }, on: { click: -> { change('questions' => nil) } } }, t('All questions')),
          *QUESTIONS.map do |q|
            h(:label, { key: q.id }, [
              h(:input, { attrs: { type: 'checkbox' }, props: { checked: @ids.include?(q.id) },
                          on: { change: -> { toggle_item('questions', @ids, q.id) } } }),
              localized(q.label),
            ])
          end,
        ]),
      ])
    end

    def difference_switch
      return if @columns.one?

      h('label.rm-diff', [
        h(:input, { attrs: { type: 'checkbox' }, props: { checked: @diff },
                    on: { change: -> { change('diff' => @diff ? nil : '1') } } }),
        t('Only differences'),
      ])
    end

    def reset_button
      return if @query.empty? && @ids.empty? && !@diff

      h('button.rm-reset', { attrs: { type: 'button' }, on: { click: -> { change('q' => nil, 'questions' => nil, 'diff' => nil) } } }, t('Reset filters'))
    end

    def normalized(text)
      text.downcase.tr('ё', 'е')
    end

    def visible?(question)
      return false unless @ids.empty? || @ids.include?(question.id)

      answers = @columns.map { |game| question.answers.fetch(game, UNVERIFIED) }
      if @columns.size > 1 && @diff && answers.none? { |a| a.value == :unknown }
        return false if answers.map(&:value).uniq.one?
      end

      words = normalized(@query).split
      return true if words.empty?

      fields = [question.aliases, *question.label, *TOPICS.fetch(question.topic)]
      searchable = normalized(fields.join(' '))
      words.all? { |word| searchable.include?(word) }
    end

    def result_groups(rows)
      return [h('p.rm-empty', t('No matching questions'))] if rows.empty?

      return [focused_question(rows.first)] if rows.one? && @columns.size > 1

      rows.group_by(&:topic).map do |topic, questions|
        h('details.rm-topic', { key: topic, attrs: { open: true } }, [
          h(:summary, localized(TOPICS.fetch(topic))),
          h(:table, [
            h(:thead, [h(:tr, [h(:th, { attrs: { scope: 'col' } }, t('Question')), *@columns.map { |game| game_heading(game) }])]),
            h(:tbody, questions.map { |q| question_row(q) }),
          ]),
        ])
      end
    end

    def focused_question(question)
      by_answer = @columns.group_by { |game| question.answers.fetch(game, UNVERIFIED).short }
      h('section.rm-focus', { key: question.id, attrs: { 'data-rule': question.id } }, [
        h(:h2, localized(question.label)),
        *by_answer.map do |short, games|
          h('section.rm-answer-group', { key: short.first }, [
            h(:h3, localized(short)),
            *games.map do |game|
              answer = question.answers.fetch(game, UNVERIFIED)
              edition = "#{game} · #{GAMES.fetch(game).first}"
              answer.detail ? answer_cell(game, answer, edition) : h(:span, edition)
            end,
          ])
        end,
      ])
    end

    def game_heading(game)
      h(:th, { key: game, attrs: { scope: 'col' } }, [
        h(:a, { attrs: { href: "/rules?game=#{game}", title: t('Open game reference') } }, game),
        h(:small, GAMES.fetch(game).first),
      ])
    end

    def question_row(question)
      h(:tr, { key: question.id, attrs: { 'data-rule': question.id } }, [
        h(:th, { attrs: { scope: 'row' } }, localized(question.label)),
        *@columns.map do |game|
          answer = question.answers.fetch(game, UNVERIFIED)
          h(:td, { key: game }, [
            h('span.rm-mobile-game', { attrs: { 'aria-hidden': 'true' } }, "#{game} · #{GAMES.fetch(game).first}"),
            answer_cell(game, answer),
          ])
        end,
      ])
    end

    def answer_cell(game, answer, heading = nil)
      return h('span.rm-na', localized(answer.short)) unless answer.detail

      edition, url = GAMES.fetch(game)
      url = "#{url}#page=#{answer.page}" if url.end_with?('.pdf')
      source = "#{edition} · #{russian? ? 'стр.' : 'p.'} #{answer.page} · #{answer.section}"
      links = [h(:a, { attrs: { href: url, target: '_blank', rel: 'noopener noreferrer' } }, source)]
      if answer.card_url
        links << h(:a, { attrs: { href: answer.card_url, target: '_blank', rel: 'noopener noreferrer' } }, t('Club card definition'))
      end
      h('details.rm-answer', [
        h(:summary, heading || localized(answer.short)),
        h(:p, localized(answer.detail)),
        h('div.rm-sources', links),
      ])
    end
  end
end
