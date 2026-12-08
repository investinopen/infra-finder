# frozen_string_literal: true

module Types
  module Filtering
    # @see ::Filtering::Scopes::Comments
    class CommentFilterInputType < ::Types::FilterScopeInputObject
      description <<~TEXT
      Filtering options for `Comment` records.
      TEXT

      inherit_from!(::Filtering::Scopes::Comments)

      argument :commentable_ids, [::GraphQL::Types::ID, { null: false }], loads: ::Types::CommentableType, as: :commentable, required: false do
        description <<~TEXT
        Filter comments by their commentable entity.
        TEXT
      end

      argument :property_reference_ids, [::GraphQL::Types::ID, { null: false }], loads: ::Types::PropertyReferenceType, as: :property_reference, required: false do
        description <<~TEXT
        Filter comments by their associated property reference.
        TEXT
      end

      argument :identity, [::Types::CommenterIdentityType, { null: false }], required: false do
        description <<~TEXT
        Filter comments by the identity of the commenter.
        TEXT
      end

      argument :scope, [::Types::DiscussionScopeType, { null: false }], required: false do
        description <<~TEXT
        Filter comments by their scope.
        TEXT
      end

      argument :target, [::Types::DiscussionTargetType, { null: false }], required: false do
        description <<~TEXT
        Filter comments by their target.
        TEXT
      end

      argument :user_ids, [::GraphQL::Types::ID, { null: false }], loads: ::Types::UserType, as: :user, required: false do
        description <<~TEXT
        Filter comments by their associated user.
        TEXT
      end

      argument :created_at, ::Types::FilterMatchTimeInputType, required: false do
        description <<~TEXT
        Filter the model's `created_at` with time constraints.
        TEXT
      end

      argument :updated_at, ::Types::FilterMatchTimeInputType, required: false do
        description <<~TEXT
        Filter the model's `updated_at` with time constraints.
        TEXT
      end
    end
  end
end
