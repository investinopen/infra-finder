# frozen_string_literal: true

module PropertyReferences
  ValueType = StoreModel.one_of do |json|
    kind = json.fetch(:kind) do
      json.fetch("kind", nil)
    end

    case kind.to_s
    in "association"
      PropertyReferences::ValueTypes::Association
    in "enum"
      PropertyReferences::ValueTypes::Enum
    in "implementation"
      PropertyReferences::ValueTypes::Implementation
    in "scalar"
      PropertyReferences::ValueTypes::Scalar
    in "structured_list"
      PropertyReferences::ValueTypes::StructuredList
    in "vocabulary"
      PropertyReferences::ValueTypes::Vocabulary
    else
      PropertyReferences::ValueTypes::Scalar
    end
  end
end
