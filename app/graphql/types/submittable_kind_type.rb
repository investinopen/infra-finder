# frozen_string_literal: true

module Types
  class SubmittableKindType < Types::BaseEnum
    description <<~TEXT
    The kind of `Submittable` entity.
    TEXT

    value "DRAFT", value: "draft" do
      description <<~TEXT
      A draft solution.
      TEXT
    end

    value "INTAKE", value: "intake" do
      description <<~TEXT
      An intake for a solution.
      TEXT
    end
  end
end
