# frozen_string_literal: true

module SolutionProperties
  module Admin
    class PropertyWrapper
      include Support::Typing
      include Dry::Core::Equalizer.new(:attribute_name)
      include Dry::Initializer[undefined: false].define -> do
        param :property, ::SolutionProperty::Type

        option :input_name, Types::Coercible::Symbol, default: proc { property.attribute_name.to_sym }
      end

      delegate :attribute_name,
        :kind,
        :meta?,
        :name,
        :ext_name,
        :code,
        :free_input_name,
        :implementation_name,
        :has_free_input?,
        to: :property

      # The properties we receive in the admin tabs CSV do not necessarily
      # correspond to the way we actually handle properties internally.
      #
      # So we normalize the properties when parsing the CSV file to possibly
      # use the actually correct properties, or omit certain properties that
      # needn't be shown.
      #
      # @api private
      # @return [<SolutionProperties::Admin::PropertyWrapper>]
      def normalize
        case kind
        in :implementation_enum
          [wrapper_for(implementation_name)]
        in :implementation_property
          [wrapper_for(implementation_name)]
        in :standard
          # approval_status should be ignored. it's not a real property
          []
        in :other_option
          # these get rendered as part of their associated inputs.
          []
        else
          [self].tap do |a|
            if has_free_input?
              a << wrapper_for(free_input_name.to_s)
            end
          end
        end
      end

      private

      def wrapper_for(name)
        property = SolutionProperty.find name

        self.class.new(property)
      end

      class << self
        # @api private
        # @see #normalize
        # @return [<SolutionProperties::Admin::PropertyWrapper>]
        def normalize(...) = new(...).normalize
      end
    end
  end
end
