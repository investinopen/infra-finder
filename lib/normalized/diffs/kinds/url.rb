# frozen_string_literal: true

module Diffs
  module Kinds
    # @see ::Types::Diffable::URLType
    class URL < ::Diffs::Kinds::Abstract
      wraps! :url
    end
  end
end
