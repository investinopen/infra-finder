# frozen_string_literal: true

module Normalized
  module Coercion
    # @see Normalized::Coercion::Strings
    class Stringifier
      extend Dry::Core::ClassAttributes

      include ObjectInspector::InspectBehaviors

      defines :indifferent, :normalize_lines, :squish, :strip, type: Types::Bool

      EMPTY = ""

      indifferent false

      normalize_lines true

      squish false

      strip true

      include Dry::Initializer[undefined: false].define -> do
        option :indifferent, Types::Bool, default: proc { self.class.indifferent }
        option :normalize_lines, Types::Bool, default: proc { self.class.normalize_lines }
        option :squish, Types::Bool, default: proc { self.class.squish }
        option :strip, Types::Bool, default: proc { self.class.strip }
      end

      # @param [String] input
      # @raise [TypeError] if input cannot be converted to a String
      # @return [String, Normalized::IndifferentString]
      def call(input)
        return EMPTY if input.empty? || input.blank?

        actual = input.kind_of?(String) ? input : String.new(input)

        actual = actual.strip if strip
        actual = actual.squish if squish
        actual = actual.encode(actual.encoding, universal_newline: true) if normalize_lines
        actual = Normalized::IndifferentString.new(actual) if indifferent

        return actual
      end

      private

      def inspect_flags(scope:)
        flags = []
        flags << :normalize_lines if normalize_lines
        flags << :squish if squish
        flags << :strip if strip

        scope.join_flags(flags)
      end
    end
  end
end
