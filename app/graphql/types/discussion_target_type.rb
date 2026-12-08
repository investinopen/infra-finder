# frozen_string_literal: true

module Types
  class DiscussionTargetType < Types::BaseEnum
    description <<~TEXT
    The target model type of a discussion.
    We want to have special handling for our more crucial models.
    TEXT

    value "SOLUTION", value: "solution" do
      description <<~TEXT
      The discussion is targeting a solution.
      TEXT
    end

    value "SOLUTION_DRAFT", value: "solution_draft" do
      description <<~TEXT
      The discussion is targeting a solution draft.
      TEXT
    end

    value "SOLUTION_INTAKE", value: "solution_intake" do
      description <<~TEXT
      The discussion is targeting a solution intake.
      TEXT
    end

    value "OTHER", value: "other" do
      description <<~TEXT
      The discussion is targeting some other resource, e.g. Provider or User.
      TEXT
    end
  end
end
