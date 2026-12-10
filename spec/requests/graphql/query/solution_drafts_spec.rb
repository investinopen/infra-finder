# frozen_string_literal: true

RSpec.describe "Query.solutionDrafts", type: :request, graphql: true do
  let_it_be(:query) do
    <<~GRAPHQL
    query getSolutionDrafts($order: SolutionDraftOrder) {
      solutionDrafts(perPage: 50, order: $order) {
        nodes {
          id
          identifier
          name
          currentState

          solution {
            id
            name
          }

          canApprove {
            ... AuthorizationResultFragment
          }

          canDestroy {
            ... AuthorizationResultFragment
          }

          canRequestReview {
            ... AuthorizationResultFragment
          }

          canReviewSubmissions {
            ... AuthorizationResultFragment
          }

          canUpdate {
            ... AuthorizationResultFragment
          }

          changedProperties {
            key
            fieldName
          }

          submission {
            ... SubmissionFragment
          }

          transitions(perPage: 5) {
            nodes {
              toState
            }
          }
        }

        pageInfo {
          totalCount
        }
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

    fragment SubmissionFragment on Submission {
      submittableKind
      revisionCyclesCount
      submissionsCount
      inReviewDuration
      approvedDuration
      rejectedDuration
      resolvedDuration
      overallWaitDuration
      waitDuration

      firstSubmittedAt
      submittedAt
      approvedAt
      rejectedAt
      resolvedAt
      lastTransitionAt
    }
    GRAPHQL
  end

  let_it_be(:provider, refind: true) do
    FactoryBot.create(:provider).tap do |prov|
      prov.assign_editor! editor_user
    end
  end

  let_it_be(:other_provider, refind: true) { FactoryBot.create :provider }

  let_it_be(:solution, refind: true) { FactoryBot.create :solution, name: "Test Solution", provider: }

  let_it_be(:other_solution, refind: true) { FactoryBot.create(:solution, name: "Other Solution", provider: other_provider) }

  let_it_be(:own_draft, refind: true) do
    solution.create_draft!(user: editor_user).tap do |draft|
      draft.update!(name: "Renamed Test Solution")

      Solutions::Validations.skip_editor_validations! do
        draft.request_review!
      end
    end
  end

  let_it_be(:other_draft, refind: true) do
    other_solution.create_draft!(user: FactoryBot.create(:user))
  end

  let(:order) { nil }

  let(:graphql_variables) { { order:, } }

  let(:full_shape) do
    gql.query do |q|
      q.prop :solution_drafts do |c|
        c.array :nodes do |nodes|
          sorted_records.each do |draft|
            nodes.item do |node|
              node[:id] = draft.to_encoded_id
              node[:name] = draft.name
              node[:current_state] = Types::SolutionDraftStateType.name_for_value(draft.state)

              node.prop :solution do |sol|
                sol[:id] = draft.solution.to_encoded_id
              end

              can_approve = draft.in_review?
              can_request_review = draft.pending?

              node.auth_results(can_approve:, can_request_review:, can_review_submissions: true, can_update: true)

              node.prop :submission do |sub|
                sub[:submittable_kind] = "DRAFT"
              end
            end
          end
        end

        c.prop :page_info do |pi|
          pi[:total_count] = sorted_records.size
        end
      end
    end
  end

  let(:limited_shape) do
    gql.query do |q|
      q.prop :solution_drafts do |c|
        c.array :nodes do |nodes|
          nodes.item do |draft|
            draft[:id] = own_draft.to_encoded_id

            draft[:name] = own_draft.name

            draft[:current_state] = "IN_REVIEW"

            draft.prop :solution do |sol|
              sol[:id] = solution.to_encoded_id
            end

            draft.auth_results(can_approve: false, can_request_review: false, can_review_submissions: false, can_update: false)

            draft.array :changed_properties do |props|
              props.item do |prop|
                prop[:key] = "name"
                prop[:field_name] = "name"
              end
            end

            draft[:submission] = nil
          end
        end

        c.prop :page_info do |pi|
          pi[:total_count] = 1
        end
      end
    end
  end

  let(:empty_shape) do
    gql.query do |q|
      q.prop :solution_drafts do |c|
        c[:nodes] = be_blank

        c.prop :page_info do |pi|
          pi[:total_count] = 0
        end
      end
    end
  end

  let(:records) { [] }

  let(:sorted_records) { order_records(records, order:) }

  def order_records(records, order: "DEFAULT")
    records.sort_by do |record|
      defaults = [
        Put.desc(record.created_at),
      ]

      submitted_at = record.reload_submission.submitted_at

      case order
      in "OLDEST"
        [
          Put.asc(record.created_at),
        ]
      in "RECENT"
        [
          Put.desc(record.created_at),
        ]
      in "RECENT_UPDATES"
        [
          Put.desc(record.updated_at),
        ]
      in "OLDEST_UPDATES"
        [
          Put.asc(record.updated_at),
        ]
      in "SUBMITTED_RECENT"
        [
          Put.desc(submitted_at, nils_first: false),
          *defaults,
        ]
      in "SUBMITTED_OLDEST"
        [
          Put.asc(submitted_at, nils_first: false),
          *defaults,
        ]
      else
        # DEFAULT
        [
          *defaults,
        ]
      end
    end
  end

  shared_examples_for "a full set" do
    let(:records) { SolutionDraft.all.to_a }

    where(:case_name, :order) do
      [
        ["no order specified", nil],
        ["DEFAULT", "DEFAULT"],
        ["recent created", "RECENT"],
        ["oldest created", "OLDEST"],
        ["oldest submitted", "SUBMITTED_OLDEST"],
        ["recent submitted", "SUBMITTED_RECENT"],
        ["recent updates", "RECENT_UPDATES"],
        ["oldest updates", "OLDEST_UPDATES"],
      ]
    end

    with_them do
      it "lists every draft" do
        expect_request! do |req|
          req.data! full_shape
        end
      end
    end
  end

  shared_examples_for "a limited set" do
    it "lists only drafts belonging to solutions the editor can access" do
      expect_request! do |req|
        req.data! limited_shape
      end
    end
  end

  shared_examples_for "an empty set" do
    it "lists no drafts" do
      expect_request! do |req|
        req.data! empty_shape
      end
    end
  end

  as_a_super_admin_user do
    it_behaves_like "a full set"
  end

  as_an_admin_user do
    it_behaves_like "a full set"
  end

  as_an_editor_user do
    it_behaves_like "a limited set"
  end

  as_a_regular_user do
    it_behaves_like "an empty set"
  end

  as_an_anonymous_user do
    it_behaves_like "an empty set"
  end
end
