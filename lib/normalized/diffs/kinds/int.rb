# frozen_string_literal: true

module Diffs
  module Kinds
    # @see ::Types::Diffable::IntType
    class Int < ::Diffs::Kinds::Abstract
      wraps! :int
    end
  end
end
