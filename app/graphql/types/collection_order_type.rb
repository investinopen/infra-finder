# frozen_string_literal: true

module Types
  # @see Resolvers::OrderedAsCollection
  class CollectionOrderType < Types::BaseEnum
    description <<~TEXT
    Sort `Collection` records by specific properties and directions.
    TEXT

    value "DEFAULT" do
      description "Sort collections by name (A-Z)."
    end

    value "RECENT" do
      description "Sort collections by newest created date."
    end

    value "OLDEST" do
      description "Sort collections by oldest created date."
    end

    value "RECENT_UPDATES" do
      description "Sort collections by most recently updated."
    end

    value "OLDEST_UPDATES" do
      description "Sort collections by least recently updated."
    end

    value "SOLUTIONS_COUNT_DESCENDING" do
      description "Sort collections by most solutions first."
    end

    value "SOLUTIONS_COUNT_ASCENDING" do
      description "Sort collections by fewest solutions first."
    end

    value "NAME_ASCENDING" do
      description "Sort collections by name in ascending (A-Z) order."
    end

    value "NAME_DESCENDING" do
      description "Sort collections by name in descending (Z-A) order."
    end
  end
end
