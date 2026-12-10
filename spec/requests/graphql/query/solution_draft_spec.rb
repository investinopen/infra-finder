# frozen_string_literal: true

RSpec.describe "Query.solutionDraft", type: :request, graphql: true do
  let(:query) do
    <<~GRAPHQL
    query getSolutionDraft($with: SolutionDraftSelectorInput!) {
      solutionDraft(with: $with) {
        id
        slug
        draftNumber

        submission {
          ... SubmissionFragment
        }

        canReviewSubmissions {
          ... AuthorizationResultFragment
        }

        canUpdate {
          ... AuthorizationResultFragment
        }

        canDestroy {
          ... AuthorizationResultFragment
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

  let_it_be(:provider, refind: true) { FactoryBot.create(:provider) }
  let_it_be(:solution, refind: true) { FactoryBot.create(:solution, provider:) }
  let_it_be(:solution_draft, refind: true) { solution.create_draft! }

  let(:can_review_submissions) { false }
  let(:can_update) { false }
  let(:can_destroy) { false }

  let(:found_shape) do
    gql.query do |q|
      q.prop :solution_draft do |m|
        m[:id] = solution_draft.to_encoded_id
        m[:slug] = solution_draft.system_slug
        m[:draft_number] = solution_draft.draft_number

        m.auth_results(can_review_submissions:, can_update:, can_destroy:)

        if can_review_submissions
          m.prop :submission do |sub|
            sub[:submittable_kind] = "DRAFT"
          end
        else
          m[:submission] = nil
        end
      end
    end
  end

  let(:blank_shape) do
    gql.query do |q|
      q[:solution_draft] = be_blank
    end
  end

  let_it_be(:valid_slug) { solution_draft.system_slug }
  let_it_be(:valid_draft_number) { solution_draft.draft_number }

  let_it_be(:valid_slug_selector) do
    {
      slug: valid_slug
    }
  end

  let_it_be(:valid_url_slug_number_selector) do
    {
      number: {
        solution: { url_slug: solution.slug },
        draft_number: valid_draft_number,
      },
    }
  end

  let_it_be(:valid_system_slug_number_selector) do
    {
      number: {
        solution: { slug: solution.system_slug },
        draft_number: valid_draft_number,
      },
    }
  end

  let_it_be(:invalid_solution_number_selector) do
    {
      number: {
        solution: { slug: solution.system_slug, url_slug: solution.slug, },
        draft_number: valid_draft_number,
      },
    }
  end

  let(:with) { { slug: solution_draft.system_slug } }

  let(:graphql_variables) do
    { with:, }
  end

  shared_examples "an invalid selector" do
    it "does not find the record" do
      expect_request! do |req|
        req.invalid_one_of! "SolutionDraftSelectorInput", count: 0
      end
    end
  end

  shared_examples "unsupported selector inputs" do
    context "when providing both solution criteria at once" do
      let(:with) { invalid_solution_number_selector }

      it "produces an invalid selector" do
        expect_request! do |req|
          req.invalid_one_of! "SolutionSelectorInput", outer_type: "SolutionDraftSelectorInput", nested_property: "number.solution", count: 2
        end
      end
    end
  end

  shared_examples "a found record" do
    it "finds the solution draft" do
      expect_request! do |req|
        req.data! found_shape
      end
    end
  end

  shared_examples "a not found record" do
    it "does not find the solution draft" do
      expect_request! do |req|
        req.data! blank_shape
      end
    end
  end

  shared_examples "an existing model lookup" do
    where(:case_name, :with) do
      [
        ["an existing solution draft slug", ref(:valid_slug_selector)],
        ["a solution url slug & draft number", ref(:valid_url_slug_number_selector)],
        ["a solution system slug & draft number", ref(:valid_system_slug_number_selector)],
      ]
    end

    with_them do
      include_examples "a found record"
    end

    include_examples "unsupported selector inputs"
  end

  shared_examples "an unauthorized lookup" do
    where(:case_name, :with) do
      [
        ["an existing solution draft slug", ref(:valid_slug_selector)],
        ["a solution url slug & draft number", ref(:valid_url_slug_number_selector)],
        ["a solution system slug & draft number", ref(:valid_system_slug_number_selector)],
      ]
    end

    with_them do
      include_examples "a not found record"
    end

    include_examples "unsupported selector inputs"
  end

  shared_examples "an authorized lookup" do
    include_examples "an existing model lookup"

    context "when looking for an unknown model by slug" do
      let(:with) { { slug: random_slug } }

      include_examples "a not found record"
    end

    context "when looking for an unknown draft by number" do
      let(:with) do
        {
          number: {
            solution: { slug: random_slug },
            draft_number: 5,
          },
        }
      end

      include_examples "a not found record"
    end

    context "when not providing proper values to the selector" do
      let(:with) { {} }

      include_examples "an invalid selector"
    end
  end

  as_a_super_admin_user do
    let(:can_review_submissions) { true }
    let(:can_update) { true }
    let(:can_destroy) { true }

    include_examples "an authorized lookup"
  end

  as_an_admin_user do
    let(:can_review_submissions) { true }
    let(:can_update) { true }
    let(:can_destroy) { true }

    include_examples "an authorized lookup"
  end

  as_an_editor_user do
    let(:can_update) { false }
    let(:can_destroy) { false }

    context "when assigned to the provider" do
      let(:can_review_submissions) { false }
      let(:can_update) { true }
      let(:can_destroy) { true }

      before do
        provider.assign_editor! current_user
      end

      include_examples "an authorized lookup"
    end

    context "when unassigned" do
      include_examples "an unauthorized lookup"
    end
  end

  as_an_anonymous_user do
    let(:can_update) { false }
    let(:can_destroy) { false }

    include_examples "an unauthorized lookup"
  end
end
