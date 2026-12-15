# frozen_string_literal: true

RSpec.describe Mutations::CollectionDestroy, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation CollectionDestroy($input: CollectionDestroyInput!) {
    collectionDestroy(input: $input) {
      destroyed
      ... ErrorFragment
    }
  }
  GRAPHQL

  let_it_be(:collection, refind: true) { FactoryBot.create :collection }

  let_mutation_input!(:collection_id) { collection.to_encoded_id }

  let(:empty_mutation_shape) { gql.empty_mutation :collection_destroy }

  shared_examples_for "an authorized mutation" do
    it "destroys the collection" do
      expect_request! do |req|
        req.effect! change(Collection, :count).by(-1)

        req.data! gql.mutation(:collection_destroy) { |m| m[:destroyed] = true }
      end
    end
  end

  shared_examples_for "an unauthorized mutation" do
    it "is not authorized" do
      expect_request! do |req|
        req.effect! keep_the_same(Collection, :count)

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
