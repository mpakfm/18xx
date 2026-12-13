# frozen_string_literal: true

# backtick_javascript: true

require 'json'
require 'lib/i18n'
require 'lib/params'
require 'lib/rules_matrix'

module View
  class RulesMatrix < Snabberb::Component
    include Lib::I18n
    include Lib::RulesMatrix

    needs :app_route, store: true

    needs :rules_catalog, store: true, default: nil
    needs :rules_load_state, store: true, default: nil

    def render
      load_catalog unless @rules_catalog || @rules_load_state
      @titles = Engine::GAME_META_BY_TITLE.keys.sort
      @params = Lib::Params::URLSearchParams.new(@app_route.partition('?').last)
      @single = @titles.find { |game| game == @params['game'] }
      @games = @params['games'].to_s.split(',') & @titles
      @games = GAMES.keys if @games.empty?
      @columns = @single ? [@single] : @games
      @ids = QUESTIONS.map(&:id) & @params['questions'].to_s.split(',')
      @query = @params['q'].to_s
      @diff = @params['diff'] == '1'
      @topic = @params['topic']
      @answered = @params['answered'] == '1'
      rows = QUESTIONS.select { |question| visible?(question) }

      h('main.rules-matrix', [
        h(:h1, t('Rules comparison')),
        h('div.rm-modes', [
          toggle(t('Compare games'), !@single) { change('game' => nil) },
          toggle(t('One game'), !!@single) { change('game' => @single || @games.first) },
        ]),
        h('div.rm-games', [*@columns.map { |game| game_button(game) }, game_picker]),
        catalog_status,
        map_links,
        h('div.rm-tools', [search_box, topic_picker, question_picker, difference_switch, answer_switch].compact),
        h('div.rm-count', [
          h(:span, { attrs: { 'aria-live': 'polite' } }, "#{t('Questions shown')}: #{rows.size}"),
          coverage(rows),
          reset_button,
        ].compact),
        *result_groups(rows),
      ].compact)
    end

    def coverage(rows)
      return unless @rules_catalog && rows.any?

      total = rows.size * @columns.size
      missing = rows.sum { |q| @columns.count { |g| answer_for(q, g).value == :unknown } }
      text = localized(["Awaiting verification: #{missing} of #{total} cells", "Ожидают сверки: #{missing} из #{total} ячеек"])
      h('span.rm-coverage', text)
    end

    def localized(pair)
      pair[russian? ? 1 : 0]
    end

    def toggle(text, pressed, disabled: false, &click)
      h(:button, { attrs: { type: 'button', 'aria-pressed': pressed.to_s, disabled: disabled }, on: { click: click } }, text)
    end

    def game_button(game)
      active = @columns.include?(game)
      toggle(game_name(game), active, disabled: !@single && active && @games.one?) do
        if @single
          change('game' => game)
        else
          toggle_item('games', @games, game)
        end
      end
    end

    def game_name(game)
      Engine::GAME_META_BY_TITLE[game]&.display_title || game
    end

    def select_input(label, options, value, &action)
      h('label.rm-select', [
        h(:span, label),
        h(:select, { attrs: { 'aria-label': label }, on: { change: ->(event) { action.call(`event.target.value`); `event.target.value = #{value}` } } },
          options.map { |id, name| h(:option, { key: id, attrs: { value: id }, props: { selected: id == value } }, name) }),
      ])
    end

    def game_picker
      titles = @single ? @titles : @titles - @games
      label = localized(@single ? ['Choose a game', 'Выбрать игру'] : ['Add a game', 'Добавить игру'])
      select_input(label, [['', '—']] + titles.map { |game| [game, game_name(game)] }, '') do |game|
        next if game.empty?
        @single ? change('game' => game) : toggle_item('games', @games, game)
      end
    end

    def map_links
      return unless @columns.include?('18ZOO')

      maps = @titles.select { |game| game.start_with?('18ZOO - Map ') }
      h(:p, [
        localized(['Choose an 18ZOO map to see its rules. ', 'Для правил 18ZOO выберите карту. ']),
        *maps.map { |game| h(:a, { attrs: { href: game_href(game) } }, "#{game[-1]} ") },
      ])
    end

    def topic_picker
      label = localized(['Section', 'Раздел'])
      opts = [['', localized(['All sections', 'Все разделы'])]] + TOPICS.map { |key, pair| [key, localized(pair)] }
      select_input(label, opts, @topic.to_s) { |topic| change('topic' => topic) }
    end

    def answer_switch
      h(:label, [
        h(:input, { attrs: { type: 'checkbox' }, props: { checked: @answered },
                    on: { change: -> { change('answered' => @answered ? nil : '1') } } }),
        localized(['With answers', 'С ответами']),
      ])
    end

    def load_catalog
      return unless `typeof window !== 'undefined' && typeof fetch === 'function'`

      store(:rules_load_state, :loading, skip: true)
      %x{
        fetch('/rules-data/club.json').then(function(response) {
          if (!response.ok) throw new Error(response.status);
          return response.text();
        }).then(function(data) { #{store(:rules_catalog, JSON.parse(`data`), skip: false)}; })
          .catch(function() { #{store(:rules_load_state, :failed)}; });
      }
    end

    def catalog_status
      return if @rules_catalog
      return h(:p, { attrs: { role: 'status' } }, localized(['Loading game references…', 'Загружаются сведения об играх…'])) unless @rules_load_state == :failed

      h(:button, { on: { click: -> { load_catalog } } }, localized(['Retry loading game references', 'Загрузить сведения об играх ещё раз']))
    end

    def answer_for(question, game)
      book = question.answers[game]
      return book if book

      return NOT_APPLICABLE if question.id.start_with?('p26-', 'p27-') && game != '18USA'

      index = @rules_catalog&.dig('games', game, question.id)
      return UNVERIFIED unless index

      record = @rules_catalog['entries'][index]

      short, source, details = record
      if question.id == 'variants' && short.first.match?(/\A\d+ · /)
        names = short.first.partition(' · ').last.split(', ')
        short = [short.first, names.map { |name| step_label(name, title: game) }.join(', ')]
      end
      details ||= ['Standard club implementation.', 'Стандартная реализация на сайте клуба.']
      Answer.new(comparison_value(question.id, short, details), short, details, nil, nil, SOURCE_ROOT + source)
    end

    # These engine outcomes have the same meaning as their printed equivalents.
    def comparison_value(id, short, detail)
      return :no if id == 'score' || (id == 'short' && short.first.start_with?('No short-sale'))
      return :no if id == 'half-pay' && short.first == 'Full payout or withhold'
      return :one if id == 'track' && short.first == 'One ordinary lay or upgrade'
      return :route if id == 'train' && short.first == 'If it has a qualifying route'
      return :yes if id == 'train' && short.first == 'Yes'

      [short, detail]
    end

    def section_link(question)
      number = SECTIONS[question.id]
      return unless number

      path = number.tr('.', '_')
      h('a.rm-reference', { attrs: { href: "http://www.fwtwr.com/18xx/rules_difference_list/#{path}.htm",
                                      target: '_blank', rel: 'noopener noreferrer' } }, "FWTWR § #{number}")
    end

    def rulebook_link(game)
      meta = Engine::GAME_META_BY_TITLE[game]
      url = BOOKS[game]&.last || (meta && meta::GAME_RULES_URL)
      url = url.values.first if url.is_a?(Hash)
      return unless url.is_a?(String) && url.start_with?('http://', 'https://')

      h(:a, { attrs: { href: url, target: '_blank', rel: 'noopener noreferrer' } }, localized(['Game rules', 'Правила игры']))
    end

    def game_href(game)
      query = Lib::Params::URLSearchParams.new('')
      query['game'] = game
      "/rules?#{query.to_query_string}"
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
      return if @query.empty? && @ids.empty? && !@diff && @topic.to_s.empty? && !@answered

      h('button.rm-reset', { attrs: { type: 'button' }, on: { click: -> { change('q' => nil, 'questions' => nil, 'diff' => nil, 'topic' => nil, 'answered' => nil) } } }, t('Reset filters'))
    end

    def normalized(text)
      text.downcase.tr('ё', 'е')
    end

    def visible?(question)
      return false unless @topic.to_s.empty? || question.topic == @topic
      return false unless @ids.empty? || @ids.include?(question.id)

      answers = @columns.map { |game| answer_for(question, game) }
      return false if @answered && answers.none? { |a| a.value != :unknown && a.value != :na }
      if @columns.size > 1 && @diff
        known = answers.reject { |a| a.value == :unknown }
        return false if known.map(&:value).uniq.size < 2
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
          h(:table, { style: { '--rm-table-width' => "#{15 + (12 * @columns.size)}rem" } }, [
            h(:thead, [h(:tr, [h(:th, { attrs: { scope: 'col' } }, t('Question')), *@columns.map { |game| game_heading(game) }])]),
            h(:tbody, questions.map { |q| question_row(q) }),
          ]),
        ])
      end
    end

    def focused_question(question)
      by_answer = @columns.group_by { |game| answer_for(question, game).short }
      h('section.rm-focus', { key: question.id, attrs: { 'data-rule': question.id } }, [
        h(:h2, localized(question.label)),
        section_link(question),
        *by_answer.map do |short, games|
          h('section.rm-answer-group', { key: short.first }, [
            h(:h3, localized(short)),
            *games.map do |game|
              answer = answer_for(question, game)
              edition = game_name(game)
              answer.detail ? answer_cell(game, answer, edition) : h(:span, [edition, ' ', rulebook_link(game)].compact)
            end,
          ])
        end,
      ].compact)
    end

    def game_heading(game)
      h(:th, { key: game, attrs: { scope: 'col' } }, [
        h(:a, { attrs: { href: game_href(game), title: t('Open game reference') } }, game_name(game)),
        h(:small, BOOKS[game]&.first || localized(['Club version', 'Клубная версия'])),
      ])
    end

    def question_row(question)
      h(:tr, { key: question.id, attrs: { 'data-rule': question.id } }, [
        h(:th, { attrs: { scope: 'row' } }, [localized(question.label), section_link(question)].compact),
        *@columns.map do |game|
          answer = answer_for(question, game)
          h(:td, { key: game }, [
            h('span.rm-mobile-game', { attrs: { 'aria-hidden': 'true' } }, game_name(game)),
            answer_cell(game, answer),
          ])
        end,
      ])
    end

    def answer_cell(game, answer, heading = nil)
      return h('span.rm-na', localized(answer.short)) if answer.value == :na
      if answer.value == :unknown
        label = @rules_load_state == :loading && !@rules_catalog ? localized(['Loading…', 'Загрузка…']) : localized(answer.short)
        return h('span.rm-na', [label, ' ', rulebook_link(game)].compact)
      end

      unless answer.page
        return h('details.rm-answer', [
          h(:summary, heading || localized(answer.short)),
          h(:p, localized(answer.detail)),
          h(:a, { attrs: { href: answer.card_url, target: '_blank', rel: 'noopener noreferrer' } },
            localized(['Club implementation · source', 'Реализация клуба · исходный код'])),
        ])
      end

      edition, url = BOOKS.fetch(game)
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
