# frozen_string_literal: true

FactoryBot.define do
  factory :collection_item do
    association(:collection)
    association(:solution)
  end
end
