# frozen_string_literal: true

module Types
  # @see Resolvers::OrderedAsDiscussionSummary
  class DiscussionSummaryOrderType < Types::BaseEnum
    description <<~TEXT
    Sort a collection of `DiscussionSummary` records by specific properties and directions.
    TEXT

    value "DEFAULT" do
      description <<~TEXT
      Sort discussion summaries by their default order.

      This sorts by state first: `ACTIVE`, `RESOLVED`, `INACTIVE`, in that order.
      Then it will sort the _oldest_ `lastCommentedAt` values to the top.
      It falls back to the _most recent_ `updatedAt` as a discriminator.
      TEXT
    end

    value "LAST_COMMENTED" do
      description <<~TEXT
      Sort discussion summaries by their last commented date.
      TEXT
    end

    value "LAST_RESOLVED" do
      description <<~TEXT
      Sort discussion summaries by their last resolved date.
      TEXT
    end

    value "LAST_REOPENED" do
      description <<~TEXT
      Sort discussion summaries by their last reopened date.
      TEXT
    end

    value "RECENT" do
      description <<~TEXT
      Sort discussion summaries by newest created date.
      TEXT
    end

    value "OLDEST" do
      description <<~TEXT
      Sort discussion summaries by oldest created date.
      TEXT
    end

    value "RECENT_UPDATES" do
      description <<~TEXT
      Sort discussion summaries by the most recent `updatedAt`.
      TEXT
    end

    value "OLDEST_UPDATES" do
      description <<~TEXT
      Sort discussion summaries by the oldest `updatedAt`.
      TEXT
    end
  end
end
