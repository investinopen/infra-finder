# frozen_string_literal: true

module SolutionProperties
  module ValueTypes
    module Types
      extend Support::Typespace

      AssociationTypeName = Coercible::String.constrained(filled: true)

      LinkMode = ::Types::ImplementationLinkModeType.dry_type.fallback("none")

      RequiredString = Coercible::String.constrained(filled: true)

      OptionalString = RequiredString.optional.fallback(nil)

      ScalarKind = ::SolutionProperties::Types::ScalarKind

      ValueKind = ::SolutionProperties::Types::ValueKind
    end
  end
end
