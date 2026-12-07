# frozen_string_literal: true

module Types
  # @see SolutionProperties::ValueTypes::SCALARS
  class ScalarKindType < Types::BaseEnum
    description <<~TEXT
    The kind of a single value, for choosing an input.
    TEXT

    value "BOOLEAN", value: "boolean" do
      description <<~TEXT
      True or false.
      TEXT
    end

    value "CONTACT", value: "contact" do
      description <<~TEXT
      A URL or an email address.
      TEXT
    end

    value "DATE", value: "date" do
      description <<~TEXT
      A calendar date.
      TEXT
    end

    value "DATETIME", value: "datetime" do
      description <<~TEXT
      A date and time.
      TEXT
    end

    value "EMAIL", value: "email" do
      description <<~TEXT
      An email address.
      TEXT
    end

    value "IMAGE", value: "image" do
      description <<~TEXT
      An uploaded image.
      TEXT
    end

    value "INTEGER", value: "integer" do
      description <<~TEXT
      A whole number.
      TEXT
    end

    value "MONEY", value: "money" do
      description <<~TEXT
      An amount of money; the currency is a separate property.
      TEXT
    end

    value "STRING", value: "string" do
      description <<~TEXT
      A single line of text.
      TEXT
    end

    value "TEXT", value: "text" do
      description <<~TEXT
      Multiple lines of text.
      TEXT
    end

    value "URL", value: "url" do
      description <<~TEXT
      An HTTP(S) URL.
      TEXT
    end

    value "YEAR", value: "year" do
      description <<~TEXT
      A year, stored as a date.
      TEXT
    end
  end
end
