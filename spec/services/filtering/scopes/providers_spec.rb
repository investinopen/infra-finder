# frozen_string_literal: true

RSpec.describe ::Filtering::Scopes::Providers, type: :filter_scope do
  include_examples "filter scope default tests"

  let_it_be(:provider_1, refind: true) { FactoryBot.create(:provider, name: "Acme Services") }
  let_it_be(:provider_2, refind: true) { FactoryBot.create(:provider, name: "Beacon Systems") }

  context "when filtering by name" do
    let_filter_arg!(:name_filter, key: :name_search) { Searching::Query.from("Acme") }

    it "includes only providers with a matching name" do
      expect_running.to include(provider_1).and(exclude(provider_2))
    end
  end

  context "when filtering by multiple solutions" do
    let_it_be(:solutions) { FactoryBot.create_list(:solution, 2, provider: provider_1) }
    let_it_be(:other_solution) { FactoryBot.create(:solution, provider: provider_2) }

    let_filter_arg!(:multiple_solutions_filter, key: :with_multiple_solutions) { true }

    it "includes only providers with more than one solution" do
      expect_running.to include(provider_1).and(exclude(provider_2))
    end
  end

  context "when filtering by no solutions" do
    let_it_be(:solution) { FactoryBot.create(:solution, provider: provider_1) }

    let_filter_arg!(:without_solutions_filter, key: :without_solutions) { true }

    it "includes only providers without solutions" do
      expect_running.to include(provider_2).and(exclude(provider_1))
    end
  end

  context "when filtering by no editors" do
    let_it_be(:editor) { FactoryBot.create(:user, editor_for: [provider_1]) }

    let_filter_arg!(:without_editors_filter, key: :without_editors) { true }

    it "includes only providers without editors" do
      expect_running.to include(provider_2).and(exclude(provider_1))
    end
  end

  context "when filtering by timestamps" do
    before do
      provider_1.update!(created_at: 2.days.ago, updated_at: 1.day.ago)
      provider_2.update!(created_at: 1.day.ago, updated_at: Time.current)
    end

    context "with created_at filter" do
      let_filter_arg!(:created_at_filter, key: :created_at) { { gteq: 1.5.days.ago.iso8601 } }

      it "includes only providers created after the specified time" do
        expect_running.to include(provider_2).and(exclude(provider_1))
      end
    end

    context "with updated_at filter" do
      let_filter_arg!(:updated_at_filter, key: :updated_at) { { lt: 12.hours.ago.iso8601 } }

      it "includes only providers updated before the specified time" do
        expect_running.to include(provider_1).and(exclude(provider_2))
      end
    end
  end
end
