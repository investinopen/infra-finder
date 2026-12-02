# frozen_string_literal: true

module Normalized
  module Coercion
    module Strings
      # @see Normalized::Coercion::Stringifier
      class Blurb < Normalized::Coercion::Stringifier
        normalize_lines true

        strip true

        squish false
      end
    end
  end
end
