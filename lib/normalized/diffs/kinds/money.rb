# frozen_string_literal: true

module Diffs
  module Kinds
    # @see ::Types::Diffable::MoneyType
    class Money < ::Diffs::Kinds::Abstract
      wraps! :money
    end
  end
end
