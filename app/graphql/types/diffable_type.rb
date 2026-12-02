# frozen_string_literal: true

module Types
  module DiffableType
    include Types::BaseInterface

    description <<~TEXT
    Diffables are typed objects that represent potential changes between values.
    TEXT

    field :changed, Boolean, null: false do
      description <<~TEXT
      Indicates whether the value has actually changed.
      TEXT
    end

    field :name, String, null: true, method: :exposed_name do
      description <<~TEXT
      The name of the value being diffed, if available.
      TEXT
    end

    field :nullable, Boolean, null: false do
      description <<~TEXT
      Indicates whether the value is nullable.
      TEXT
    end
  end
end
