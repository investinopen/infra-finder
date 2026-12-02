# frozen_string_literal: true

module Types
  module Diffable
    # @see ::Diffs::Kinds::UserKind
    # @!generator normalized:type
    class UserKindType < ::Types::Diffable::Abstract
      wraps! :user_kind

      graphql_name "DiffableUserKind"

      description <<~TEXT
      A typed diff object for UserKind.
      TEXT

      field :old_user_kind, ::Types::UserKindType, null: false do
        description <<~TEXT
        The old value.
        TEXT
      end

      field :new_user_kind, ::Types::UserKindType, null: false do
        description <<~TEXT
        The new value.
        TEXT
      end
    end
  end
end
