# frozen_string_literal: true

RSpec.describe Mutations::ProviderEditorAssignmentDestroy, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation ProviderEditorAssignmentDestroy($input: ProviderEditorAssignmentDestroyInput!) {
    providerEditorAssignmentDestroy(input: $input) {
      destroyed
      destroyedId

      ... ErrorFragment
    }
  }
  GRAPHQL

  let_it_be(:provider, refind: true) { FactoryBot.create(:provider) }

  let_it_be(:editor, refind: true) { FactoryBot.create(:user) }

  let_it_be(:assignment, refind: true) { provider.assign_editor!(editor) }

  let_mutation_input!(:provider_editor_assignment_id) { assignment.to_encoded_id }

  let(:empty_mutation_shape) { gql.empty_mutation :provider_editor_assignment_destroy }

  let(:destroyed_mutation_shape) do
    gql.mutation(:provider_editor_assignment_destroy) do |m|
      m[:destroyed] = true
      m[:destroyed_id] = provider_editor_assignment_id
    end
  end

  shared_examples_for "an authorized mutation" do
    it "removes the assignment" do
      expect_request! do |req|
        req.effect! change(ProviderEditorAssignment, :count).by(-1)

        req.data! destroyed_mutation_shape
      end
    end
  end

  shared_examples_for "an unauthorized mutation" do
    it "is not authorized" do
      expect_request! do |req|
        req.effect! keep_the_same(ProviderEditorAssignment, :count)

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
