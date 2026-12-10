FROM docker.io/library/ruby:3.4-slim-bookworm
WORKDIR /18xx
ENV RACK_ENV=production BUNDLE_WITHOUT=development:test BUNDLE_JOBS=2 BUNDLE_RETRY=3 OPAL_PREFORK_DISABLE=true NEW_RELIC_AGENT_ENABLED=false
RUN apt-get update && apt-get install -y --no-install-recommends build-essential libpq-dev libffi-dev libyaml-dev pkg-config git python3 ca-certificates && rm -rf /var/lib/apt/lists/*
COPY Gemfile Gemfile.lock ./
RUN gem install bundler -v 2.6.9 --no-document && bundle _2.6.9_ install
COPY . .
RUN bundle exec ruby -r ./lib/assets -e "Assets.new(cache: false).combine(['1887']); File.write('public/assets/version.json', JSON.generate(hash: '563d58277', url: 'https://github.com/tobymao/18xx/commit/563d58277', version_epochtime: Time.now.to_i.to_s))" && rm -rf build
CMD ["bundle","exec","unicorn","-c","config/unicorn.rb"]
