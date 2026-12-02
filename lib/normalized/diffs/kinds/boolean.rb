# frozen_string_literal: true

module Diffs
  module Kinds
    # @see ::Types::Diffable::BooleanType
    class Boolean < Abstract
      wraps! :boolean
    end
  end
end
