# frozen_string_literal: true

module Submissions
  # @see Submissions::Refresher
  class Refresh < Support::SimpleServiceOperation
    service_klass Submissions::Refresher
  end
end
