# frozen_string_literal: true

module Normalized
  module Coercion
    module Strings
      # @see Normalized::Coercion::Stringifier
      class Email < Normalized::Coercion::Stringifier
        indifferent true

        normalize_lines false

        squish true
      end
    end
  end
end
