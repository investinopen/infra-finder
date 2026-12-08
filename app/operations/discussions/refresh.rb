# frozen_string_literal: true

module Discussions
  # @see Discussions::Refresher
  class Refresh < Support::SimpleServiceOperation
    service_klass Discussions::Refresher
  end
end
