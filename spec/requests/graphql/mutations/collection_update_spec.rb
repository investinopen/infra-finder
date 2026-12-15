# frozen_string_literal: true

RSpec.describe Mutations::CollectionUpdate, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation CollectionUpdate($input: CollectionUpdateInput!) {
    collectionUpdate(input: $input) {
      collection {
        name
        publication
      }
      ... ErrorFragment
    }
  }
  GRAPHQL

  let_it_be(:collection, refind: true) { FactoryBot.create :collection }

  let_it_be(:editor, refind: true) { FactoryBot.create(:user, :accepted_terms, editor_for: FactoryBot.create(:provider)) }

  let_mutation_input!(:collection_id) { collection.to_encoded_id }
  let_mutation_input!(:name) { "Renamed" }

  let(:empty_mutation_shape) { gql.empty_mutation :collection_update }

  let(:valid_mutation_shape) do
    gql.mutation(:collection_update) do |m|
      m.prop(:collection) do |p|
        p[:name] = name
        p[:publication] = "UNPUBLISHED"
      end
    end
  end

  shared_examples_for "an authorized mutation" do
    it "updates the collection" do
      expect_request! do |req|
        req.effect! change { collection.reload.name }.to(name)

        req.data! valid_mutation_shape
      end
    end

    context "when only publishing" do
      let(:mutation_input) { { collectionId: collection.to_encoded_id, publication: "PUBLISHED" } }

      let(:valid_mutation_shape) do
        gql.mutation(:collection_update) do |m|
          m.prop(:collection) do |p|
            p[:name] = collection.name
            p[:publication] = "PUBLISHED"
          end
        end
      end

      it "publishes the collection and leaves the rest" do
        expect_request! do |req|
          req.effect! change { collection.reload.published? }.from(false).to(true)
          req.effect! keep_the_same { collection.reload.name }

          req.data! valid_mutation_shape
        end
      end
    end
  end

  shared_examples_for "an unauthorized mutation" do
    it "is not authorized" do
      expect_request! do |req|
        req.effect! keep_the_same { collection.reload.updated_at }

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
    let(:current_user) { editor }

    it_behaves_like "an unauthorized mutation"
  end

  as_a_regular_user do
    it_behaves_like "an unauthorized mutation"
  end

  as_an_anonymous_user do
    it_behaves_like "an unauthorized mutation"
  end
end
