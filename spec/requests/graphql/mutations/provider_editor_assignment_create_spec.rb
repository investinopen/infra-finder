# frozen_string_literal: true

RSpec.describe Mutations::ProviderEditorAssignmentCreate, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation ProviderEditorAssignmentCreate($input: ProviderEditorAssignmentCreateInput!) {
    providerEditorAssignmentCreate(input: $input) {
      providerEditorAssignment {
        user { email }
      }
      ... ErrorFragment
    }
  }
  GRAPHQL

  let_it_be(:provider, refind: true) { FactoryBot.create :provider }

  let_it_be(:user, refind: true) { FactoryBot.create :user }

  let_mutation_input!(:provider_id) { provider.to_encoded_id }
  let_mutation_input!(:user_id) { user.to_encoded_id }

  let(:empty_mutation_shape) { gql.empty_mutation :provider_editor_assignment_create }

  let(:valid_mutation_shape) do
    gql.mutation(:provider_editor_assignment_create) do |m|
      m.prop(:provider_editor_assignment) do |a|
        a.prop(:user) do |u|
          u[:email] = user.email
        end
      end
    end
  end

  shared_examples_for "an authorized mutation" do
    it "makes the user an editor" do
      expect_request! do |req|
        req.effect! change { user.reload.kind }.from("unassigned").to("editor")

        req.data! valid_mutation_shape
      end
    end

    context "when the user is already an editor of the provider" do
      let(:expected_shape) do
        gql.mutation(:provider_editor_assignment_create, no_global_errors: false) do |m|
          m[:provider_editor_assignment] = be_blank

          m.global_errors do |ge|
            ge.error :provider_editor_already_assigned
          end
        end
      end

      before do
        provider.assign_editor!(user)
      end

      it "refuses" do
        expect_request! do |req|
          req.effect! keep_the_same(ProviderEditorAssignment, :count)

          req.data! expected_shape
        end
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
    it_behaves_like "an authorized mutation"
  end

  as_an_admin_user do
    it_behaves_like "an authorized mutation"
  end

  as_an_editor_user do
    it_behaves_like "an unauthorized mutation"
  end

  as_an_anonymous_user do
    it_behaves_like "an unauthorized mutation"
  end
end
