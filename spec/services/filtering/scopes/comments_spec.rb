# frozen_string_literal: true

RSpec.describe ::Filtering::Scopes::Comments, type: :filter_scope do
  include_examples "filter scope default tests"

  let_it_be(:solution) { FactoryBot.create(:solution) }
  let_it_be(:solution_draft) { solution.create_draft! }
  let_it_be(:property_reference) { FactoryBot.create(:property_reference) }
  let_it_be(:admin) { FactoryBot.create(:user, :with_admin) }
  let_it_be(:user) { FactoryBot.create(:user) }
  let_it_be(:general_comment, refind: true) { FactoryBot.create(:comment, commentable: solution, user: admin) }
  let_it_be(:property_comment, refind: true) { FactoryBot.create(:comment, commentable: solution, property_reference:, user:) }
  let_it_be(:draft_comment) { FactoryBot.create(:comment, commentable: solution_draft, user:) }

  context "when filtering by commentable" do
    let_filter_arg!(:commentable_filter, key: :commentable) { [solution] }

    it "includes only comments for the specified commentable" do
      expect_running.to include(general_comment, property_comment).and(exclude(draft_comment))
    end
  end

  context "when filtering by property reference" do
    let_it_be(:other_property_comment) do
      FactoryBot.create(:comment, commentable: solution, property_reference: FactoryBot.create(:property_reference), user:)
    end

    let_filter_arg!(:property_reference_filter, key: :property_reference) { [property_reference] }

    it "includes only comments for the specified property reference" do
      expect_running.to include(property_comment).and(exclude(general_comment, draft_comment, other_property_comment))
    end
  end

  context "when filtering by identity" do
    let_filter_arg!(:identity_filter, key: :identity) { ["admin"] }

    it "includes only comments from the specified commenter identity" do
      expect_running.to include(general_comment).and(exclude(property_comment, draft_comment))
    end
  end

  context "when filtering by scope" do
    let_filter_arg!(:scope_filter, key: :scope) { ["property"] }

    it "includes only comments with the specified scope" do
      expect_running.to include(property_comment).and(exclude(general_comment, draft_comment))
    end
  end

  context "when filtering by target" do
    let_filter_arg!(:target_filter, key: :target) { ["solution"] }

    it "includes only comments with the specified target" do
      expect_running.to include(general_comment, property_comment).and(exclude(draft_comment))
    end
  end

  context "when filtering by user" do
    let_filter_arg!(:user_filter, key: :user) { [admin] }

    it "includes only comments by the specified user" do
      expect_running.to include(general_comment).and(exclude(property_comment, draft_comment))
    end
  end

  context "when filtering by timestamps" do
    before do
      general_comment.update!(created_at: 2.days.ago, updated_at: 1.day.ago)
      property_comment.update!(created_at: 1.day.ago, updated_at: Time.current)
    end

    context "with created_at filter" do
      let_filter_arg!(:created_at_filter, key: :created_at) { { gteq: 1.5.days.ago.iso8601 } }

      it "includes only comments created after the specified time" do
        expect_running.to include(property_comment).and(exclude(general_comment))
      end
    end

    context "with updated_at filter" do
      let_filter_arg!(:updated_at_filter, key: :updated_at) { { lt: 12.hours.ago.iso8601 } }

      it "includes only comments updated before the specified time" do
        expect_running.to include(general_comment).and(exclude(property_comment))
      end
    end
  end
end
