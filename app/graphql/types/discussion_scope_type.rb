# frozen_string_literal: true

module Types
  class DiscussionScopeType < Types::BaseEnum
    description <<~TEXT
    The scope of the discussion / comment.
    TEXT

    value "GENERAL", value: "general" do
      description <<~TEXT
      The discussion / comment is scoped to a general context / on the resource as a whole.
      TEXT
    end

    value "PROPERTY", value: "property" do
      description <<~TEXT
      The discussion / comment is scoped to a specific property of a resource.

      This only applies to solution-like resources, e.g. when `target` is not `OTHER`.
      TEXT
    end
  end
end
