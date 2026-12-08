# frozen_string_literal: true

module Discussions
  # @see Discussions::Resolver
  class Resolve < Support::SimpleServiceOperation
    service_klass Discussions::Resolver
  end
end
