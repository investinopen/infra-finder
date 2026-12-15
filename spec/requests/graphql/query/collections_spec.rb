# frozen_string_literal: true

RSpec.describe "Query.collections", type: :request, graphql: true do
  let_it_be(:alpha, refind: true) { FactoryBot.create :collection, name: "Alpha Archives" }
  let_it_be(:beta, refind: true) { FactoryBot.create :collection, name: "Beta Repositories" }

  let_it_be(:solution, refind: true) { FactoryBot.create :solution, :unpublished }

  let(:query) do
    <<~GRAPHQL
    query($order: CollectionOrder, $filters: CollectionFilterInput, $urlSlug: String) {
      collections(order: $order, filters: $filters) {
        nodes { id }
        pageInfo { totalCount }
      }

      collection(urlSlug: $urlSlug) {
        name
        solutionsCount
        solutions { nodes { id } }
      }
    }
    GRAPHQL
  end

  let(:order) { "DEFAULT" }
  let(:filters) { {} }

  before do
    beta.add_solutions!([solution])

    make_graphql_request! query, token:, variables: { order:, filters:, urlSlug: beta.slug }, operation: nil
  end

  def ids = graphql_response(:data, :collections, :nodes).pluck("id")

  shared_examples_for "a manager of collections" do
    it "lists them by name" do
      expect(ids).to eq [alpha, beta].map(&:to_encoded_id)
    end

    it "reads one with its solutions, published or not" do
      expect(graphql_response(:data, :collection)).to include(
        "name" => "Beta Repositories",
        "solutionsCount" => 1,
        "solutions" => { "nodes" => [{ "id" => solution.to_encoded_id }] }
      )
    end

    context "when ordering by solutions" do
      let(:order) { "SOLUTIONS_COUNT_DESCENDING" }

      it "puts the largest first" do
        expect(ids).to eq [beta, alpha].map(&:to_encoded_id)
      end
    end

    context "when searching by name" do
      let(:filters) { { nameSearch: { needle: "arch" } } }

      it "lists only the matches" do
        expect(ids).to eq [alpha.to_encoded_id]
      end
    end
  end

  shared_examples_for "someone without access" do
    it "finds nothing" do
      expect(ids).to be_blank
      expect(graphql_response(:data, :collection)).to be_blank
    end
  end

  as_a_super_admin_user { it_behaves_like "a manager of collections" }
  as_an_admin_user { it_behaves_like "a manager of collections" }
  as_an_editor_user { it_behaves_like "someone without access" }
  as_an_anonymous_user { it_behaves_like "someone without access" }
end
