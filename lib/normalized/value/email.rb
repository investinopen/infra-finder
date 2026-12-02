# frozen_string_literal: true

module Normalized
  module Value
    # A wrapper around a normalized email value.
    #
    # Emails are compared case-insensitively.
    class Email < Abstract
      wraps! :email

      private

      # @param [String] left The left-hand side value
      # @param [String] right The right-hand side value
      # @return [Integer] Comparison result
      def cmp(left, right) = left.casecmp(right)

      def compare_equality(left, right) = left.casecmp?(right)
    end
  end
end
