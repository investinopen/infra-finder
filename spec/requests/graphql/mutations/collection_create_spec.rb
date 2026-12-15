# frozen_string_literal: true

RSpec.describe Mutations::CollectionCreate, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation CollectionCreate($input: CollectionCreateInput!) {
    collectionCreate(input: $input) {
      collection {
        name
        description
      }
      ... ErrorFragment
    }
  }
  GRAPHQL

  let_mutation_input!(:name) { "New Collection" }
  let_mutation_input!(:description) { "What it is for." }

  let(:empty_mutation_shape) { gql.empty_mutation :collection_create }

  let(:valid_mutation_shape) do
    gql.mutation(:collection_create) do |m|
      m.prop(:collection) do |p|
        p[:name] = name
        p[:description] = description
      end
    end
  end

  shared_examples_for "an authorized mutation" do
    it "creates a new collection" do
      expect_request! do |req|
        req.effect! execute_safely

        req.data! valid_mutation_shape
      end
    end
  end

  shared_examples_for "an unauthorized mutation" do
    it "is not authorized" do
      expect_request! do |req|
        req.effect! execute_safely

        req.unauthorized!

        req.data! empty_mutation_shape
      end
    end
  end

  as_a_super_admin_user do
    include_examples "an authorized mutation"
  end

  as_an_admin_user do
    include_examples "an authorized mutation"
  end

  as_an_editor_user do
    include_examples "an unauthorized mutation"
  end

  as_an_anonymous_user do
    include_examples "an unauthorized mutation"
  end
end
