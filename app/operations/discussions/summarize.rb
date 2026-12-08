# frozen_string_literal: true

module Discussions
  # @see Discussions::Summarizer
  class Summarize < Support::SimpleServiceOperation
    service_klass Discussions::Summarizer
  end
end
