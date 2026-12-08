# frozen_string_literal: true

FactoryBot.define do
  factory :property_reference do
    sequence(:name) { |n| "solution_property_#{n}" }

    value_type do
      {
        "kind" => "scalar"
      }
    end
  end
end
