# frozen_string_literal: true

module Types
  # @see SolutionProperties::ValueTypes::Vocabulary
  class VocabularyValueType < Types::BaseObject
    graphql_name "VocabularyValue"

    description <<~TEXT
    One or more records from a controlled vocabulary.
    TEXT

    implements ::Types::SolutionPropertyValueDetailsType

    field :vocabulary, ::Types::ControlledVocabularyType, null: false, method: :vocab do
      description <<~TEXT
      The vocabulary to choose from.
      TEXT
    end

    field :multiple, Boolean, null: false do
      description <<~TEXT
      Whether more than one record can be chosen.
      TEXT
    end

    field :other_property_key, String, null: true do
      description <<~TEXT
      The free-text property used when the "Other" record is chosen.
      TEXT
    end
  end
end
