FROM ruby:4.0.3

WORKDIR /app

COPY Gemfile Gemfile.lock medidas.gemspec ./
COPY lib/medidas/version.rb lib/medidas/
RUN bundle install

CMD ["sleep", "infinity"]
