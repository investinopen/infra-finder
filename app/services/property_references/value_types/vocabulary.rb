# frozen_string_literal: true

module PropertyReferences
  module ValueTypes
    class Vocabulary < Abstract
      top_level! :vocabulary

      attribute :vocab_name, :string
      attribute :multiple, :boolean, default: false
      attribute :other_property_key, :string

      def vocab
        @vocab ||= ::ControlledVocabulary.find(vocab_name)
      end

      private

      def inspect_flags(scope:)
        flags = [vocab.name]

        flags << "multiple" if multiple

        scope.join_flags(flags)
      end
    end
  end
end
