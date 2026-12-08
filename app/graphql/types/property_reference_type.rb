# frozen_string_literal: true

module Types
  # @see PropertyReference
  class PropertyReferenceType < Types::AbstractModel
    description <<~TEXT
    A reference to a `SolutionProperty` that can be tied to comments, discussions, etc.
    TEXT

    field :status, ::Types::PropertyReferenceStatusType, null: false do
      description <<~TEXT
      The status of the property reference, either active or orphaned.
      TEXT
    end

    field :name, ::Types::PropertyNameType, null: true, method: :active_name do
      description <<~TEXT
      The (active) property name value, if it exists.
      TEXT
    end

    field :orphan_name, String, null: true do
      description <<~TEXT
      The (orphaned) property name value, if it exists.
      TEXT
    end

    field :property, ::Types::SolutionPropertyType, null: true do
      description <<~TEXT
      The associated solution property, if it exists.
      TEXT
    end
  end
end
