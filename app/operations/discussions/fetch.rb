# frozen_string_literal: true

module Discussions
  # @see Discussions::Fetcher
  class Fetch < Support::SimpleServiceOperation
    service_klass Discussions::Fetcher
  end
end
