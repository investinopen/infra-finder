# frozen_string_literal: true

module Types
  class PropertyReferenceStatusType < Types::BaseEnum
    description <<~TEXT
    The status of a property reference.
    TEXT

    value "ACTIVE", value: "active" do
      description <<~TEXT
      The referenced property is active and exists on solutions / drafts / intakes.
      TEXT
    end

    value "ORPHANED", value: "orphaned" do
      description <<~TEXT
      The referenced property is orphaned and no longer exists.
      TEXT
    end

    value "UNKNOWN", value: "unknown" do
      description <<~TEXT
      The status of the property reference is unknown.

      This should not occur naturally but exists as a fallback type.
      TEXT
    end
  end
end
