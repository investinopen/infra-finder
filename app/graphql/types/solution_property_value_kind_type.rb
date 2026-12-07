# frozen_string_literal: true

module Types
  class SolutionPropertyValueKindType < Types::BaseEnum
    description <<~TEXT
    Solution property value kind enum
    TEXT

    value "ASSOCIATION", value: "association" do
      description <<~TEXT
      TEXT
    end

    value "ENUM", value: "enum" do
      description <<~TEXT
      TEXT
    end

    value "IMPLEMENTATION", value: "implementation" do
      description <<~TEXT
      TEXT
    end

    value "SCALAR", value: "scalar" do
      description <<~TEXT
      TEXT
    end

    value "STRUCTURED_FIELD", value: "structured_field" do
      description <<~TEXT
      TEXT
    end

    value "STRUCTURED_LIST", value: "structured_list" do
      description <<~TEXT
      TEXT
    end

    value "VOCABULARY", value: "vocabulary" do
      description <<~TEXT
      TEXT
    end
  end
end
