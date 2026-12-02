# frozen_string_literal: true

module Normalized
  # The type registry used by the normalized type system, for calculating diffs, etc.
  TypeRegistry = Support::Schemas::TypeContainer.new.configure do |tc|
    tc.add! :type_name, Normalized::Types::NormalizedTypeName

    tc.add! :boolean, Normalized::Types::Boolean
    tc.add! :blurb, Normalized::Types::Blurb
    tc.add! :email, Normalized::Types::NormalizedEmail
    tc.add! :inline, Normalized::Types::Inline
    tc.add! :int, Normalized::Types::Int
    tc.add! :money, Normalized::Types::Money
    tc.add! :name, Normalized::Types::Name
    tc.add! :url, Normalized::Types::URL
    tc.add! :user_kind, Normalized::Types::UserKind
  end
end
