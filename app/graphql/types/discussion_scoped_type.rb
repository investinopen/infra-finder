# frozen_string_literal: true

module Types
  module DiscussionScopedType
    include Types::BaseInterface

    description <<~TEXT
    A component in the discussion system, either a Discussion itself or a Comment.
    TEXT

    field :scope, Types::DiscussionScopeType, null: false do
      description <<~TEXT
      The scope of the discussion.
      TEXT
    end

    field :target, Types::DiscussionTargetType, null: false do
      description <<~TEXT
      The target of the discussion.
      TEXT
    end

    field :property_reference, Types::PropertyReferenceType do
      description <<~TEXT
      The property reference associated with the discussion (if applicable).
      TEXT
    end

    load_association! :property_reference
  end
end
