# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    class Vocabulary < Abstract
      top_level! :vocabulary

      option :vocab, ::ControlledVocabulary::Type, default: proc { property.vocab }
      option :multiple, Types::Bool, default: proc { property.kind == :multi_option }
      option :other_property_key, Types::OptionalString, default: proc { property.other_property&.name }

      private

      def inspect_flags(scope:)
        flags = [vocab.name]

        flags << "multiple" if multiple

        scope.join_flags(flags)
      end
    end
  end
end
