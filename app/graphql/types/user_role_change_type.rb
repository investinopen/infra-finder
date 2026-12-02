# frozen_string_literal: true

module Types
  # @see Users::RoleChange
  class UserRoleChangeType < Types::BaseObject
    description <<~TEXT
    Represents changes to a user's roles as part of the `user` mutation.
    TEXT

    field :admin, ::Types::Diffable::BooleanType, null: false do
      description <<~TEXT
      The admin role diff.
      TEXT
    end

    field :changed, Boolean, null: false do
      description <<~TEXT
      Indicates whether any of the user's roles have changed.
      TEXT
    end

    field :kind, ::Types::Diffable::UserKindType, null: false do
      description <<~TEXT
      The user kind diff.
      TEXT
    end

    field :super_admin, ::Types::Diffable::BooleanType, null: false do
      description <<~TEXT
      The super admin role diff.
      TEXT
    end
  end
end
