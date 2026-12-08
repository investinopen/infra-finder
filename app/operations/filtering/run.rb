# frozen_string_literal: true

module Filtering
  # An operation for running the Filtering::Runner service.
  #
  # @api private
  # @note Primarily used within tests.
  # @see Filtering::Runner
  class Run < Support::SimpleServiceOperation
    service_klass Filtering::Runner
  end
end
