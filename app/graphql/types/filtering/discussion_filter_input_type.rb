# frozen_string_literal: true

module Types
  module Filtering
    # @see ::Filtering::Scopes::Discussions
    class DiscussionFilterInputType < ::Types::FilterScopeInputObject
      description <<~TEXT
      Filtering options for `Discussion` records.
      TEXT

      inherit_from!(::Filtering::Scopes::Discussions)

      argument :in_state, [::Types::DiscussionStateType, { null: false }], required: false do
        description <<~TEXT
        Filter discussions by their state.
        TEXT
      end

      argument :commentable_ids, [::GraphQL::Types::ID, { null: false }], loads: ::Types::CommentableType, as: :commentable, required: false do
        description <<~TEXT
        Filter discussions by their commentable entity.
        TEXT
      end

      argument :property_reference_ids, [::GraphQL::Types::ID, { null: false }], loads: ::Types::PropertyReferenceType, as: :property_reference, required: false do
        description <<~TEXT
        Filter discussions by their associated property reference.
        TEXT
      end

      argument :scope, [::Types::DiscussionScopeType, { null: false }], required: false do
        description <<~TEXT
        Filter discussions by their scope.
        TEXT
      end

      argument :target, [::Types::DiscussionTargetType, { null: false }], required: false do
        description <<~TEXT
        Filter discussions by their target.
        TEXT
      end

      argument :last_commented_at, ::Types::FilterMatchTimeInputType, required: false do
        description <<~TEXT
        Filter the model's `last_commented_at` with time constraints.
        TEXT
      end

      argument :last_resolved_at, ::Types::FilterMatchTimeInputType, required: false do
        description <<~TEXT
        Filter the model's `last_resolved_at` with time constraints.
        TEXT
      end

      argument :last_reopened_at, ::Types::FilterMatchTimeInputType, required: false do
        description <<~TEXT
        Filter the model's `last_reopened_at` with time constraints.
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
