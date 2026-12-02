# frozen_string_literal: true

module Normalized
  module Value
    # A wrapper around a normalized type value.
    #
    # @abstract
    class Abstract
      extend Dry::Core::ClassAttributes
      extend Dry::Initializer

      include Comparable
      include ObjectInspector::InspectBehaviors
      include Normalized::WrapsType
      include Support::Typing

      param :value, Types::Any

      # @param [Object] other The object to compare with
      # @return [Integer, nil] Comparison result or nil if not comparable
      def <=>(other)
        return nil if other.nil? && !nullable?

        other_value = self.class.extract(other)

        cmp(value, other_value)
      end

      # @param [Object] other The object to compare with
      def ==(other)
        return value.nil? if other.nil?

        other_value = self.class.extract(other)

        compare_equality(value, other_value)
      end

      private

      # @abstract
      # @return [Integer, nil]
      def cmp(left, right)
        left <=> right
      end

      # @abstract
      # @return [Boolean]
      def compare_equality(left, right)
        left == right
      end

      def inspect_identification = identify(:value)

      class << self
        # @param [Normalized::Value::Abstract, Object, nil] source The source to extract the value from
        # @raise [Normalized::IncompatibleValueError] If the value cannot be extracted
        # @return [Object]
        def extract(source)
          case source
          in ^(self)
            source.value
          in ^(dry_type)
            dry_type[source]
          in nil then nil
          else
            raise ::Normalized::IncompatibleValueError, "Cannot extract value for #{self} from #{source.inspect}"
          end
        end

        def after_type_configuration!
          super

          param :value, dry_type
        end
      end
    end
  end
end
