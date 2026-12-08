# frozen_string_literal: true

module Types
  class DiscussionSummaryStateType < Types::BaseEnum
    description <<~TEXT
    The state of a discussion summary.
    TEXT

    value "ACTIVE", value: "active" do
      description <<~TEXT
      There are active discussions associated with the commentable.
      TEXT
    end

    value "RESOLVED", value: "resolved" do
      description <<~TEXT
      All discussions associated with the commentable have been resolved.
      TEXT
    end

    value "INACTIVE", value: "inactive" do
      description <<~TEXT
      There has not yet been any discussion activity for the commentable.

      This is an empty state and happens with new records.
      TEXT
    end
  end
end
