# frozen_string_literal: true

FactoryBot.define do
  factory :comment do
    association :commentable, factory: :solution
    association :user

    body { Faker::Lorem.sentence }
  end
end
