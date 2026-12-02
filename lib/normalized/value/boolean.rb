# frozen_string_literal: true

module Normalized
  module Value
    # A wrapper around a normalized boolean value.
    #
    # `false` canonically sorts before `true`.
    class Boolean < Abstract
      wraps! :boolean

      private

      # @param [Boolean] left The left-hand side value
      # @param [Boolean] right The right-hand side value
      # @return [Integer] Comparison result
      def cmp(left, right)
        if left ^ right
          left ? 1 : -1
        else
          0
        end
      end
    end
  end
end
