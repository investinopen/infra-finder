# frozen_string_literal: true

RSpec.describe Mutations::SolutionCreateDraft, type: :request, graphql: :mutation do
  mutation_query! <<~GRAPHQL
  mutation SolutionCreateDraft($input: SolutionCreateDraftInput!) {
    solutionCreateDraft(input: $input) {
      solutionDraft {
        currentState

        canUpdate {
          ... AuthorizationResultFragment
        }

        canDestroy {
          ... AuthorizationResultFragment
        }

        draftNumber

        solution {
          id
          name
        }

        transitions {
          nodes {
            fromState
            toState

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

  let_it_be(:editor, refind: true) { FactoryBot.create(:user, :accepted_terms, editor_for: provider) }

  let_it_be(:solution, refind: true) { FactoryBot.create :solution, provider: }

  let_mutation_input!(:solution_id) { solution.to_encoded_id }

  let(:expected_draft_number) { solution.next_draft_number }

  let(:can_update) { false }
  let(:can_destroy) { false }

  let(:drafts_limit_exceeded_shape) do
    gql.mutation(:solution_create_draft, no_global_errors: false) do |m|
      m[:solution_draft] = be_blank

      m.global_errors do |ge|
        ge.error(:drafts_limit_exceeded, count: solution.drafts_limit)
      end
    end
  end

  let(:empty_mutation_shape) { gql.empty_mutation :solution_create_draft }

  let(:valid_mutation_shape) do
    gql.mutation(:solution_create_draft) do |m|
      m.prop(:solution_draft) do |d|
        d[:current_state] = "PENDING"
        d[:draft_number] = expected_draft_number

        d.auth_results(can_update:, can_destroy:)

        d.prop :solution do |sol|
          sol[:id] = solution_id
          sol[:name] = solution.name
        end

        d.prop :transitions do |t|
          t.array :nodes do |n|
            n.item do |trx|
              trx[:from_state] = nil
              trx[:to_state] = "PENDING"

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
    it "creates a pending draft" do
      expect_request! do |req|
        req.effect! change(SolutionDraft, :count).by(1)

        req.data! valid_mutation_shape
      end
    end

    context "when there are too many pending drafts" do
      before do
        solution.drafts_limit.times do
          solution.create_draft!
        end
      end

      it "refuses to create another draft" do
        expect_request! do |req|
          req.effect! keep_the_same(SolutionDraft, :count)

          req.data! drafts_limit_exceeded_shape
        end
      end
    end
  end

  as_an_admin_user do
    let(:can_update) { true }
    let(:can_destroy) { true }

    include_examples "an authorized mutation"
  end

  as_an_editor_user do
    include_examples "an unauthorized mutation"

    context "when assigned to the provider" do
      let(:current_user) { editor }

      let(:can_update) { true }
      let(:can_destroy) { true }

      include_examples "an authorized mutation"
    end
  end

  as_an_anonymous_user do
    include_examples "an unauthorized mutation"
  end
end
