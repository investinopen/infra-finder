# frozen_string_literal: true

module Types
  # @see Resolvers::OrderedAsDiscussion
  class DiscussionOrderType < Types::BaseEnum
    description <<~TEXT
    Sort a collection of `Discussion` records by specific properties and directions.
    TEXT

    value "DEFAULT" do
      description "Sort discussions by their default order."
    end

    value "LAST_COMMENTED" do
      description "Sort discussions by their last commented date."
    end

    value "LAST_RESOLVED" do
      description "Sort discussions by their last resolved date."
    end

    value "LAST_REOPENED" do
      description "Sort discussions by their last reopened date."
    end

    value "RECENT" do
      description "Sort discussions by newest created date."
    end

    value "OLDEST" do
      description "Sort discussions by oldest created date."
    end
  end
end
