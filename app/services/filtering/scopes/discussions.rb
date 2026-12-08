# frozen_string_literal: true

module Filtering
  module Scopes
    # The filtering scope implementation for {Discussion}.
    class Discussions < ::Filtering::FilterScope[::Discussion]
      simple_state_filter! :discussion_states do |arg|
        arg.description <<~TEXT
        Filter discussions by their state.
        TEXT
      end

      simple_scope_filter! :commentable, :commentables do |arg|
        arg.description <<~TEXT
        Filter discussions by their commentable entity.
        TEXT
      end

      simple_scope_filter! :property_reference, :property_references do |arg|
        arg.description <<~TEXT
        Filter discussions by their associated property reference.
        TEXT
      end

      simple_scope_filter! :scope, :discussion_scopes do |arg|
        arg.description <<~TEXT
        Filter discussions by their scope.
        TEXT
      end

      simple_scope_filter! :target, :discussion_targets do |arg|
        arg.description <<~TEXT
        Filter discussions by their target.
        TEXT
      end

      time_match! :last_commented_at

      time_match! :last_resolved_at

      time_match! :last_reopened_at

      timestamps!
    end
  end
end
