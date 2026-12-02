# frozen_string_literal: true

module Normalized
  module Types
    extend Support::Typespace

    NormalizedTypeName = Normalized::System["types.name"]

    Stringish = ::Normalized::IndifferentString::Type | String

    IndifferentString = ::Normalized::IndifferentString::Type.constructor { ::Normalized::IndifferentString.new(_1) }

    NormalizedString = ->(normalizer, **constraints) do
      base = Stringish

      base = base.constrained(**constraints) if constraints.any?

      base.constructor do |value|
        Normalized::Coercion["strings.#{normalizer}"].(value)
      end
    end

    Boolean = Params::Bool.default(false).fallback(false)

    Blurb = NormalizedString["blurb"]

    Inline = NormalizedString["inline"]

    Int = Coercible::Integer.optional.fallback(nil)

    Money = Instance(::Money).optional.constructor do |input|
      Normalized::Coercion["money"].(input)
    end

    Name = NormalizedString["name", filled: true]

    NormalizedEmail = NormalizedString["email", email: true]

    URL = NormalizedString["url", http_uri: true]

    UserKind = PostgresEnums.dry_type(:user_kind, default: "anonymous")
      .fallback("anonymous")
      .gql_type("::Types::UserKindType")
  end
end
