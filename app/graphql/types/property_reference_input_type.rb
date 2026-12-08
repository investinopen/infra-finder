# frozen_string_literal: true

module Types
  class PropertyReferenceInputType < Types::BaseInputObject
    description <<~TEXT
    An input type that can be used to specify a property reference
    for targeting comments.
    TEXT

    one_of

    argument :name, Types::PropertyNameType, required: false do
      description <<~TEXT
      The name of the property (available on `SolutionProperty.name`)
      TEXT
    end

    argument :slug, Types::SlugType, required: false do
      description <<~TEXT
      The slug of the property reference (available on `PropertyReference.slug`)
      TEXT
    end

    argument :id, ID, loads: ::Types::PropertyReferenceType, as: :property_reference, required: false do
      description <<~TEXT
      The ID of the property reference.
      TEXT
    end

    # @return [PropertyReference, nil]
    def prepare
      if name.present?
        load_record_with(::PropertyReference, name, find_by: :name)
      elsif slug.present?
        load_record_with(::PropertyReference, slug)
      elsif property_reference.present?
        property_reference
      end
    end
  end
end
