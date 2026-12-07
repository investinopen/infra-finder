# frozen_string_literal: true

source "https://rubygems.org"

# STDLIB
gem "csv", "~> 3"
gem "logger"
gem "msgpack"
gem "observer"
gem "sorted_set", "~> 1"

# Rails / Database
gem "rails", "~> 8.1.4.1"
gem "pg", "~> 1.7"
gem "pg_query", "~> 6.2"
gem "activerecord-cte", "~> 0.3"
gem "active_record_distinct_on", "~> 1.10"
gem "active_snapshot", "~> 1.2"
gem "after_commit_everywhere", "~> 1.3"
gem "friendly_id", "~> 5.5"
gem "frozen_record", "~> 0.27"
gem "retryable", "~> 3.0"
gem "scenic", "~> 1.9"
gem "solid_cache", "~> 1.0"
gem "store_model", "~> 4.6"
gem "view_component", "~> 4.15"

# Jobs
gem "good_job", "~> 4.22"
gem "job-iteration", "~> 1.15"

# dry-rb
gem "dry-auto_inject", "~> 1.2"
gem "dry-cli"
gem "dry-container", "~> 0.11"
gem "dry-core", "~> 1.2"
gem "dry-effects", "~> 0.5"
gem "dry-files", "~> 1.1"
gem "dry-initializer", "~> 3.2"
gem "dry-matcher", "~> 1.0"
gem "dry-monads", "~> 1.11"
gem "dry-rails", "~> 0.8"
gem "dry-schema", "~> 1.15"
gem "dry-struct", "~> 1.8"
gem "dry-system", "~> 1.2"
gem "dry-transformer", "~> 1.0"
gem "dry-types", "~> 1.9"
gem "dry-validation", "~> 1.11"

# GraphQL
gem "async", "~> 2.36"
gem "graphql", "~> 2.5"
gem "graphql-fragment_cache", "~> 1.22"
gem "search_object_graphql", "~> 1.0", require: %w[search_object search_object/plugin/graphql]

# Assets
gem "cssbundling-rails"
gem "heroicon", "~> 1.0.0"
gem "jsbundling-rails"
gem "propshaft"
gem "stimulus-rails"
gem "turbo-rails"

# Misc
gem "absolute_time", "~> 1.0"
gem "active_link_to", "~> 1.0"
gem "acts_as_list", "~> 1.1"
gem "acts-as-taggable-on", "~> 13.0"
gem "activerecord-session_store", "~> 2.3"
gem "addressable", ">= 2.8"
gem "anyway_config", "~> 2.8"
gem "bcrypt", "~> 3.1"
gem "countries", "~> 8.1"
gem "device_detector"
gem "devise", "~> 5.0"
gem "doorkeeper", "~> 5.9"
gem "doorkeeper-openid_connect"
gem "hashdiff", "~> 1.2"
gem "kaminari", "~> 1.3.3"
gem "lutaml-model"
gem "money-rails", "~> 3.0"
gem "naught", "~> 1.1"
gem "nokogiri", "~> 1.19"
gem "noticed", "~> 3.1"
gem "object_identifier"
gem "object_inspector"
gem "oj", "~> 3.17"
gem "pg_search", "~> 2.4"
gem "premailer", "~> 1.32"
gem "premailer-rails", "~> 1.12"
gem "action_policy", "~> 0.7"
gem "action_policy-graphql", "~> 0.6"
gem "hashids", "~> 1.0"
gem "jwt", "~> 3.1"
gem "put", "~> 0.3"
gem "ransack", "~> 4.4.0"
gem "request_store", "~> 1.7.0"
gem "rolify", "~> 6.0"
gem "sessions", "~> 0.3.0"
gem "sqids", "~> 0.2"
gem "statesman", "~> 13.3"
gem "strip_attributes", "~> 2.0"
gem "tzinfo", "~> 2.0"
gem "validate_url", "~> 1.0"
gem "version_gem"
gem "with_advisory_lock", "~> 7.5"
gem "zaru", "~> 1.0"

# File processing
gem "aws-sdk-s3", "~> 1.233"
gem "content_disposition", "~> 1.0"
gem "ffi", "~> 1.16"
gem "image_processing", "~> 2.2"
gem "ruby-vips", "~> 2.3"
gem "marcel"
gem "shrine", "~> 3.10"
gem "shrine-tus", "~> 3.0"
gem "shrine-url", "~> 2.4"
gem "tus-server", "~> 2.3", require: %w[tus/server tus/storage/s3 tus/storage/filesystem]

# Server / Ruby
gem "bootsnap", "~> 1.26", require: false
gem "pry-rails", "~> 0.3"
gem "puma", "~> 8.0"
gem "rack-cors", "~> 3.0"
gem "rollbar", "~> 3.7"
gem "sucker_punch", "~> 3.3"

group :development do
  gem "kamal", "~> 2.12", require: false
  gem "rubocop", "1.92.0", require: false
  gem "rubocop-factory_bot", "2.28.0", require: false
  gem "rubocop-rails", "2.38.0", require: false
  gem "rubocop-rspec", "3.10.2", require: false
  gem "rubocop-rspec_rails", "2.33.0", require: false
  gem "ruby-prof", require: false
  gem "stackprof", require: false
  gem "web-console"
end

group :development, :test do
  gem "erb_lint", "~> 0.9", require: false
  gem "factory_bot_rails", "~> 6.5"
  gem "faker", "~> 3.8"
  gem "rspec", "~> 3.13"
  gem "rspec-rails", "~> 8.0"
  gem "yard", "~> 0.9"
  gem "yard-activerecord"
  gem "yard-activesupport-concern"
end

group :test do
  gem "database_cleaner-active_record", "~> 2.2"
  gem "rspec-collection_matchers", "~> 1.2"
  gem "rspec-its"
  gem "rspec-json_expectations", "~> 2.2"
  gem "rspec-parameterized", "~> 2.0"
  gem "simplecov", "~> 1.3", require: false
  gem "test-prof", "~> 1.6"
  gem "timecop", "~> 0.9"
  gem "webmock", "~> 3.30"
end
