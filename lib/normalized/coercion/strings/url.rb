# frozen_string_literal: true

module Normalized
  module Coercion
    module Strings
      # @see Normalized::Coercion::Stringifier
      class URL < Normalized::Coercion::Stringifier
        normalize_lines false

        squish true
      end
    end
  end
end
