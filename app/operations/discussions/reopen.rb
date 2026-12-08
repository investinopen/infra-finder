# frozen_string_literal: true

module Discussions
  # @see Discussions::Reopener
  class Reopen < Support::SimpleServiceOperation
    service_klass Discussions::Reopener
  end
end
