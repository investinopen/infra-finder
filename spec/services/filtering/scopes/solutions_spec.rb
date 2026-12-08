# frozen_string_literal: true

RSpec.describe ::Filtering::Scopes::Solutions, type: :filter_scope do
  include_examples "filter scope default tests"

  let_it_be(:solution_1, refind: true) { FactoryBot.create(:solution, name: "Acme Platform") }
  let_it_be(:solution_2, refind: true) { FactoryBot.create(:solution, name: "Beacon Service") }

  context "when filtering by name" do
    let_filter_arg!(:name_filter, key: :name_search) { Searching::Query.from("Acme") }

    it "includes only solutions with a matching name" do
      expect_running.to include(solution_1).and(exclude(solution_2))
    end
  end

  context "when filtering by publication" do
    let_it_be(:published_solution) { FactoryBot.create(:solution, :published) }

    let_filter_arg!(:publication_filter, key: :publication) { ["published"] }

    it "includes only solutions with the specified publication status" do
      expect_running.to include(published_solution).and(exclude(solution_1, solution_2))
    end
  end

  context "when filtering by claim state" do
    let_it_be(:editor) { FactoryBot.create(:user, editor_for: [solution_1.provider]) }

    before { solution_1.save! }

    let_filter_arg!(:claim_state_filter, key: :claim_state) { ["claimed"] }

    it "includes only solutions with the specified claim state" do
      expect_running.to include(solution_1).and(exclude(solution_2))
    end
  end

  context "when filtering by provider" do
    let_filter_arg!(:provider_filter, key: :provider) { [solution_1.provider] }

    it "includes only solutions for the specified provider" do
      expect_running.to include(solution_1).and(exclude(solution_2))
    end
  end

  context "when filtering by solution category" do
    let_it_be(:solution_category) { FactoryBot.create(:solution_category) }

    before { solution_1.update!(solution_categories: [solution_category]) }

    let_filter_arg!(:category_filter, key: :solution_category) { [solution_category] }

    it "includes only solutions in the specified category" do
      expect_running.to include(solution_1).and(exclude(solution_2))
    end
  end

  context "when filtering by editable by viewer" do
    let_it_be(:editor) { FactoryBot.create(:user, editor_for: [solution_1.provider]) }

    let(:current_user) { editor }

    let_filter_arg!(:editable_filter, key: :editable_by_viewer) { true }

    it "includes only solutions the viewer can edit" do
      expect_running.to include(solution_1).and(exclude(solution_2))
    end

    context "with an admin viewer" do
      let_it_be(:admin) { FactoryBot.create(:user, :with_admin) }

      let(:current_user) { admin }

      it "includes all solutions" do
        expect_running.to include(solution_1, solution_2)
      end
    end
  end

  context "when filtering by pending drafts" do
    let_it_be(:pending_draft) { solution_1.create_draft! }
    let_it_be(:reviewable_draft) { solution_2.create_draft!.tap { _1.transition_to!(:in_review) } }

    let_filter_arg!(:pending_drafts_filter, key: :with_pending_drafts) { true }

    it "includes only solutions with a pending draft" do
      expect_running.to include(solution_1).and(exclude(solution_2))
    end
  end

  context "when filtering by reviewable drafts" do
    let_it_be(:pending_draft) { solution_1.create_draft! }
    let_it_be(:reviewable_draft) { solution_2.create_draft!.tap { _1.transition_to!(:in_review) } }

    let_filter_arg!(:reviewable_drafts_filter, key: :with_reviewable_drafts) { true }

    it "includes only solutions with a draft in review" do
      expect_running.to include(solution_2).and(exclude(solution_1))
    end
  end

  context "when filtering by completeness" do
    before do
      solution_1.update_columns(missing_properties: [])
      solution_2.update_columns(missing_properties: ["mission"])
    end

    context "with complete solutions" do
      let_filter_arg!(:complete_filter, key: :complete) { true }

      it "includes only complete solutions" do
        expect_running.to include(solution_1).and(exclude(solution_2))
      end
    end

    context "with incomplete solutions" do
      let_filter_arg!(:complete_filter, key: :complete) { false }

      it "includes only incomplete solutions" do
        expect_running.to include(solution_2).and(exclude(solution_1))
      end
    end
  end

  context "when filtering by empty properties count" do
    before do
      solution_1.update_columns(empty_properties_count: 3)
      solution_2.update_columns(empty_properties_count: 10)
    end

    let_filter_arg!(:empty_properties_filter, key: :empty_properties_count) { { gteq: 2, lteq: 5 } }

    it "includes only solutions with a matching empty properties count" do
      expect_running.to include(solution_1).and(exclude(solution_2))
    end
  end

  context "when filtering by timestamps" do
    before do
      solution_1.update!(created_at: 2.days.ago, updated_at: 1.day.ago)
      solution_2.update!(created_at: 1.day.ago, updated_at: Time.current)
    end

    context "with created_at filter" do
      let_filter_arg!(:created_at_filter, key: :created_at) { { gteq: 1.5.days.ago.iso8601 } }

      it "includes only solutions created after the specified time" do
        expect_running.to include(solution_2).and(exclude(solution_1))
      end
    end

    context "with updated_at filter" do
      let_filter_arg!(:updated_at_filter, key: :updated_at) { { lt: 12.hours.ago.iso8601 } }

      it "includes only solutions updated before the specified time" do
        expect_running.to include(solution_1).and(exclude(solution_2))
      end
    end
  end
end
