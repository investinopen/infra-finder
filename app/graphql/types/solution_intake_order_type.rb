# frozen_string_literal: true

module Types
  # @see Resolvers::OrderedAsSolutionIntake
  class SolutionIntakeOrderType < Types::BaseEnum
    description <<~TEXT
    Sort a collection of `SolutionIntake` records by specific properties and directions.
    TEXT

    value "DEFAULT" do
      description "Sort intakes with the most recently created first."
    end

    value "RECENT" do
      description "Sort intakes by newest created date."
    end

    value "OLDEST" do
      description "Sort intakes by oldest created date."
    end

    value "SUBMITTED_OLDEST" do
      description "Sort intakes by oldest submitted date."
    end

    value "SUBMITTED_RECENT" do
      description "Sort intakes by most recently submitted date."
    end

    value "RECENT_UPDATES" do
      description "Sort intakes by most recently updated."
    end

    value "OLDEST_UPDATES" do
      description "Sort intakes by least recently updated."
    end
  end
end
