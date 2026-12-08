# frozen_string_literal: true

module Filtering
  module Scopes
    # The filtering scope implementation for {Comment}.
    class Comments < ::Filtering::FilterScope[::Comment]
      simple_scope_filter! :commentable, :commentables do |arg|
        arg.description <<~TEXT
        Filter comments by their commentable entity.
        TEXT
      end

      simple_scope_filter! :property_reference, :property_references do |arg|
        arg.description <<~TEXT
        Filter comments by their associated property reference.
        TEXT
      end

      simple_filter! :identity, :commenter_identities do |arg|
        arg.description <<~TEXT
        Filter comments by the identity of the commenter.
        TEXT
      end

      simple_scope_filter! :scope, :discussion_scopes do |arg|
        arg.description <<~TEXT
        Filter comments by their scope.
        TEXT
      end

      simple_scope_filter! :target, :discussion_targets do |arg|
        arg.description <<~TEXT
        Filter comments by their target.
        TEXT
      end

      simple_scope_filter! :user, :users do |arg|
        arg.description <<~TEXT
        Filter comments by their associated user.
        TEXT
      end

      timestamps!
    end
  end
end
