# frozen_string_literal: true

module Types
  # @see Implementations::AbstractImplementation.link_mode
  class ImplementationLinkModeType < Types::BaseEnum
    description <<~TEXT
    How many supporting links an implementation takes.
    TEXT

    value "NONE", value: "none" do
      description <<~TEXT
      No links.
      TEXT
    end

    value "SINGLE", value: "single" do
      description <<~TEXT
      One link.
      TEXT
    end

    value "MANY", value: "many" do
      description <<~TEXT
      Any number of links.
      TEXT
    end
  end
end
