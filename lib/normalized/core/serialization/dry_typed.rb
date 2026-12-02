# frozen_string_literal: true

module Normalized
  module Serialization
    module DryTyped
      extend ActiveSupport::Concern

      included do
        extend Dry::Core::ClassAttributes
      end

      module ClassMethods
        def casts_with_dry_type!
          singleton_class.prepend Normalized::Serialization::DryTyped::Casting
        end
      end

      module Casting
        # @param [Object] value
        # @return [Object] casted value according to dry_type
        def cast(value)
          dry_type[value]
        rescue Dry::Types::ConstraintError => e
          if normalized_type.nullable
            return nil
          else
            raise Lutaml::Model::TypeError, e.message
          end
        end
      end
    end
  end
end
