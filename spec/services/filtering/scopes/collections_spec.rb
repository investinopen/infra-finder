# frozen_string_literal: true

RSpec.describe ::Filtering::Scopes::Collections, type: :filter_scope do
  include_examples "filter scope default tests"

  let_it_be(:collection_1, refind: true) { FactoryBot.create(:collection, name: "Acme Services") }
  let_it_be(:collection_2, refind: true) { FactoryBot.create(:collection, name: "Beacon Systems") }

  context "when filtering by name" do
    let_filter_arg!(:name_filter, key: :name_search) { Searching::Query.from("Acme") }

    it "includes only collections with a matching name" do
      expect_running.to include(collection_1).and(exclude(collection_2))
    end
  end
end
