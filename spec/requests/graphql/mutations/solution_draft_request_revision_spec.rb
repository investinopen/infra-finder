# frozen_string_literal: true

RSpec.describe Mutations::SolutionDraftRequestRevision, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation SolutionDraftRequestRevision($input: SolutionDraftRequestRevisionInput!) {
    solutionDraftRequestRevision(input: $input) {
      solutionDraft {
        currentState

        canUpdate {
          ... AuthorizationResultFragment
        }

        canDestroy {
          ... AuthorizationResultFragment
        }

        transitions {
          nodes {
            fromState
            toState
            memo

            initiator {
              id
            }
          }
        }
      }
      ... ErrorFragment
    }
  }

  fragment AuthorizationResultFragment on AuthorizationResult {
    value
    message
    reasons {
      details
      fullMessages
    }
  }
  GRAPHQL

  let_it_be(:provider, refind: true) { FactoryBot.create :provider }

  let_it_be(:editor, refind: true) { FactoryBot.create(:user, :accepted_terms).tap { provider.assign_editor!(_1) } }

  let_it_be(:solution, refind: true) { FactoryBot.create :solution, provider:, **complete_solution_attributes(:actual) }

  let_it_be(:solution_draft, refind: true) { solution.create_draft!(user: editor).tap(&:request_review!) }

  let_mutation_input!(:solution_draft_id) { solution_draft.to_encoded_id }
  let_mutation_input!(:memo) { "A memo" }

  let(:empty_mutation_shape) { gql.empty_mutation :solution_draft_request_revision }

  let(:can_update) { false }

  let(:can_destroy) { false }

  let(:valid_mutation_shape) do
    gql.mutation(:solution_draft_request_revision) do |m|
      m.prop(:solution_draft) do |d|
        d[:current_state] = "PENDING"

        d.auth_results(can_update:, can_destroy:)

        d.prop :transitions do |t|
          t.array :nodes do |n|
            n.item do |trx|
              trx[:from_state] = "IN_REVIEW"
              trx[:to_state] = "PENDING"
              trx[:memo] = memo

              trx.prop :initiator do |i|
                i[:id] = current_user.to_encoded_id
              end
            end
          end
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

  shared_examples_for "an authorized mutation" do
    it "sends the draft back to pending" do
      expect_request! do |req|
        req.effect! change { solution_draft.current_state(force_reload: true) }.from("in_review").to("pending")

        req.data! valid_mutation_shape
      end
    end

    context "when the draft is pending" do
      before { solution_draft.request_revision! }

      include_examples "an unauthorized mutation"
    end
  end

  as_a_super_admin_user do
    let(:can_update) { true }
    let(:can_destroy) { true }

    include_examples "an authorized mutation"
  end

  as_an_admin_user do
    let(:can_update) { true }
    let(:can_destroy) { true }

    include_examples "an authorized mutation"
  end

  context "as the solution's editor" do
    let(:current_user) { editor }

    include_examples "an unauthorized mutation"
  end

  as_an_anonymous_user do
    include_examples "an unauthorized mutation"
  end
end
