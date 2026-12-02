# frozen_string_literal: true

RSpec.describe Mutations::ProviderUpdate, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation ProviderUpdate($input: ProviderUpdateInput!) {
    providerUpdate(input: $input) {
      provider {
        name
      }
      ... ErrorFragment
    }
  }
  GRAPHQL

  let_it_be(:provider, refind: true) { FactoryBot.create :provider }

  let_it_be(:editor, refind: true) { FactoryBot.create(:user, :accepted_terms, editor_for: provider) }

  let_mutation_input!(:provider_id) { provider.to_encoded_id }
  let_mutation_input!(:name) { "Renamed" }

  let(:empty_mutation_shape) { gql.empty_mutation :provider_update }

  let(:valid_mutation_shape) do
    gql.mutation(:provider_update) do |m|
      m.prop(:provider) do |p|
        p[:name] = name
      end
    end
  end

  shared_examples_for "an authorized mutation" do
    it "updates the provider" do
      expect_request! do |req|
        req.effect! change { provider.reload.name }.to(name)

        req.data! valid_mutation_shape
      end
    end
  end

  shared_examples_for "an unauthorized mutation" do
    it "is not authorized" do
      expect_request! do |req|
        req.effect! keep_the_same { provider.reload.updated_at }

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
