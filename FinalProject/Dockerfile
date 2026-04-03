FROM ruby:2.6.10

ENV APP_HOME=/app \
    BUNDLE_WITHOUT=production \
    RAILS_ENV=development

RUN apt-get update -qq \
    && apt-get install -y --no-install-recommends build-essential nodejs sqlite3 libsqlite3-dev shared-mime-info \
    && rm -rf /var/lib/apt/lists/*

WORKDIR $APP_HOME

COPY Gemfile Gemfile.lock ./
RUN gem install bundler:2.4.22 \
    && bundle _2.4.22_ config set without "$BUNDLE_WITHOUT" \
    && bundle _2.4.22_ install

COPY . .

EXPOSE 3000

CMD ["bash", "-lc", "bundle exec rails db:prepare && bundle exec rails server -b 0.0.0.0 -p 3000"]
