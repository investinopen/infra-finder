# frozen_string_literal: true

module Normalized
  module Coercion
    module Strings
      # @see Normalized::Coercion::Stringifier
      class Inline < Normalized::Coercion::Stringifier
        normalize_lines false

        squish true
      end
    end
  end
end
