FROM docker.io/library/ruby:3.4-slim-bookworm
WORKDIR /18xx
ENV RACK_ENV=production BUNDLE_WITHOUT=development:test BUNDLE_JOBS=2 BUNDLE_RETRY=3 OPAL_PREFORK_DISABLE=true NEW_RELIC_AGENT_ENABLED=false
RUN apt-get update && apt-get install -y --no-install-recommends build-essential libpq-dev libffi-dev libyaml-dev pkg-config git python3 ca-certificates && rm -rf /var/lib/apt/lists/*
COPY Gemfile Gemfile.lock ./
RUN gem install bundler -v 2.6.9 --no-document && bundle _2.6.9_ install
COPY . .
RUN bundle exec ruby -r ./lib/assets -e 'Assets.new(cache: false).combine(:all)' && rm -rf build
ARG SOURCE_REVISION
RUN ruby -rjson -e 'revision = ENV["SOURCE_REVISION"].to_s; repo = "https://github.com/mpakfm/18xx"; \
  File.write("public/assets/version.json", JSON.generate(hash: revision.empty? ? "local" : revision[0, 9], \
  url: revision.empty? ? repo : "#{repo}/commit/#{revision}", version_epochtime: Time.now.to_i.to_s))'
CMD ["bundle","exec","unicorn","-c","config/unicorn.rb"]
