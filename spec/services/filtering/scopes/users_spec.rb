# frozen_string_literal: true

RSpec.describe ::Filtering::Scopes::Users, type: :filter_scope do
  include_examples "filter scope default tests"

  let_it_be(:user_1, refind: true) { FactoryBot.create(:user, :with_admin, name: "Alice Smith", email: "alice@example.com") }
  let_it_be(:user_2, refind: true) { FactoryBot.create(:user, name: "Bob Jones", email: "bob@example.com") }

  context "when filtering by email" do
    let_filter_arg!(:email_filter, key: :email) { user_1.email }

    it "includes only users with the specified email" do
      expect_running.to include(user_1).and(exclude(user_2))
    end
  end

  context "when filtering by name" do
    let_filter_arg!(:name_filter, key: :name_search) { Searching::Query.from("Alice") }

    it "includes only users with a matching name" do
      expect_running.to include(user_1).and(exclude(user_2))
    end
  end

  context "when filtering by kind" do
    let_filter_arg!(:kind_filter, key: :kind) { ["admin"] }

    it "includes only users of the specified kind" do
      expect_running.to include(user_1).and(exclude(user_2))
    end
  end

  context "when filtering by current sign-in time" do
    before do
      user_1.update!(current_sign_in_at: 2.days.ago)
      user_2.update!(current_sign_in_at: 1.day.ago)
    end

    let_filter_arg!(:sign_in_filter, key: :current_sign_in_at) { { gteq: 1.5.days.ago.iso8601 } }

    it "includes only users who signed in after the specified time" do
      expect_running.to include(user_2).and(exclude(user_1))
    end
  end

  context "when filtering by sign-in count" do
    before do
      user_1.update!(sign_in_count: 1)
      user_2.update!(sign_in_count: 3)
    end

    let_filter_arg!(:sign_in_count_filter, key: :sign_in_count) { { gteq: 2 } }

    it "includes only users with a matching sign-in count" do
      expect_running.to include(user_2).and(exclude(user_1))
    end
  end

  context "when filtering by timestamps" do
    before do
      user_1.update!(created_at: 2.days.ago, updated_at: 1.day.ago)
      user_2.update!(created_at: 1.day.ago, updated_at: Time.current)
    end

    context "with created_at filter" do
      let_filter_arg!(:created_at_filter, key: :created_at) { { gteq: 1.5.days.ago.iso8601 } }

      it "includes only users created after the specified time" do
        expect_running.to include(user_2).and(exclude(user_1))
      end
    end

    context "with updated_at filter" do
      let_filter_arg!(:updated_at_filter, key: :updated_at) { { lt: 12.hours.ago.iso8601 } }

      it "includes only users updated before the specified time" do
        expect_running.to include(user_1).and(exclude(user_2))
      end
    end
  end
end
