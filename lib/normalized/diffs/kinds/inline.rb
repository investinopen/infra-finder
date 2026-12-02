# frozen_string_literal: true

module Diffs
  module Kinds
    # @see ::Types::Diffable::InlineType
    class Inline < Abstract
      wraps! :inline
    end
  end
end
