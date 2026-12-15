# frozen_string_literal: true

FactoryBot.define do
  factory :collection do
    name { Faker::Company.unique.name }
    description { "Solutions that go well together." }

    trait :published do
      publication { "published" }
    end
  end
end
