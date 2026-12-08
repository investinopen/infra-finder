# frozen_string_literal: true

FactoryBot.define do
  factory :discussion do
    association :commentable, factory: :solution

    trait :resolved do
      after(:create) do |discussion|
        discussion.transition_to! :resolved
      end
    end

    trait :reopened do
      resolved

      after(:create) do |discussion|
        discussion.transition_to! :reopened
      end
    end
  end
end
