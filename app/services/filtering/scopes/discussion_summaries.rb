# frozen_string_literal: true

module Filtering
  module Scopes
    # The filtering scope implementation for {DiscussionSummary}.
    class DiscussionSummaries < ::Filtering::FilterScope[::DiscussionSummary]
      boolean_scope! :active do |arg|
        arg.description <<~TEXT
        Filter only to active discussion summaries.
        TEXT
      end

      simple_scope_filter! :state, :discussion_summary_states do |arg|
        arg.description <<~TEXT
        Filter discussions by their state.
        TEXT
      end

      simple_scope_filter! :commentable, :commentables do |arg|
        arg.description <<~TEXT
        Filter discussions by their commentable entity.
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
