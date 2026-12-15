# frozen_string_literal: true

RSpec.describe Mutations::CollectionRemoveSolutions, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation CollectionRemoveSolutions($input: CollectionRemoveSolutionsInput!) {
    collectionRemoveSolutions(input: $input) {
      collection {
        solutionsCount
        solutions { nodes { id } }
      }
      ... ErrorFragment
    }
  }
  GRAPHQL

  let_it_be(:collection, refind: true) { FactoryBot.create :collection }

  let_it_be(:solution, refind: true) { FactoryBot.create :solution }

  let_mutation_input!(:collection_id) { collection.to_encoded_id }
  let_mutation_input!(:solution_ids) { [solution.to_encoded_id] }

  let(:empty_mutation_shape) { gql.empty_mutation :collection_remove_solutions }

  let(:valid_mutation_shape) do
    gql.mutation(:collection_remove_solutions) do |m|
      m.prop(:collection) do |c|
        c[:solutions_count] = 0
        c[:solutions] = { nodes: [] }
      end
    end
  end

  before { collection.add_solutions!([solution]) }

  shared_examples_for "an authorized mutation" do
    it "removes the solution" do
      expect_request! do |req|
        req.effect! change(CollectionItem, :count).by(-1)

        req.data! valid_mutation_shape
      end
    end

    context "when it has already been removed" do
      before { collection.remove_solutions!([solution]) }

      it "changes nothing" do
        expect_request! do |req|
          req.effect! keep_the_same(CollectionItem, :count)

          req.data! valid_mutation_shape
        end
      end
    end
  end

  shared_examples_for "an unauthorized mutation" do
    it "is not authorized" do
      expect_request! do |req|
        req.effect! keep_the_same(CollectionItem, :count)

        req.unauthorized!

        req.data! empty_mutation_shape
      end
    end
  end

  as_a_super_admin_user do
    it_behaves_like "an authorized mutation"
  end

  as_an_admin_user do
    it_behaves_like "an authorized mutation"
  end

  as_an_editor_user do
    it_behaves_like "an unauthorized mutation"
  end

  as_a_regular_user do
    it_behaves_like "an unauthorized mutation"
  end

  as_an_anonymous_user do
    it_behaves_like "an unauthorized mutation"
  end
end
