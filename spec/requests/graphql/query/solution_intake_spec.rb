# frozen_string_literal: true

RSpec.describe "Query.solutionIntake", type: :request, graphql: true do
  let_it_be(:pending_intake, refind: true) { FactoryBot.create :solution_intake }

  let_it_be(:rejected_intake, refind: true) do
    FactoryBot.create(:solution_intake).tap do |intake|
      intake.transition_to!(:in_review)
      intake.transition_to!(:rejected)
    end
  end

  let(:query) do
    <<~GRAPHQL
    query getSolutionIntake($slug: Slug!) {
      solutionIntake(slug: $slug) {
        snowflake
        currentState
        firstName
        uploadToken

        submission {
          ... SubmissionFragment
        }

        canReviewSubmissions {
          ... AuthorizationResultFragment
        }

        canSubmit {
          ... AuthorizationResultFragment
        }

        canReset {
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

  let(:can_review_submissions) { false }
  let(:can_submit) { false }
  let(:can_reset) { false }
  let(:upload_token) { nil }

  let(:has_upload_token) { false }

  let(:expected_state) { Types::SolutionIntakeStateType.name_for_value(intake.state) }
  let(:expected_snowflake) { intake.snowflake.to_s }
  let(:expected_first_name) { intake.first_name }

  let(:found_shape) do
    gql.query do |q|
      q.prop :solution_intake do |m|
        m[:snowflake] = expected_snowflake
        m[:current_state] = expected_state
        m[:first_name] = expected_first_name

        if has_upload_token
          m[:upload_token] = be_present
        else
          m[:upload_token] = nil
        end

        m.auth_results(can_review_submissions:, can_submit:, can_reset:)

        if can_review_submissions
          m.prop :submission do |sub|
            sub[:submittable_kind] = "INTAKE"
          end
        else
          m[:submission] = nil
        end
      end
    end
  end

  let(:blank_shape) do
    gql.query do |q|
      q[:solution_intake] = be_blank
    end
  end

  let(:graphql_variables) do
    { slug: intake.system_slug }
  end

  shared_examples "a found intake" do
    it "finds the solution intake" do
      expect_request! do |req|
        req.data! found_shape
      end
    end
  end

  shared_examples "a not found intake" do
    it "does not find the solution intake" do
      expect_request! do |req|
        req.data! blank_shape
      end
    end
  end

  shared_examples_for "privileged requests" do
    let(:can_review_submissions) { true }

    where(:case_name, :intake, :can_submit, :can_reset) do
      [
        ["with a rejected intake", ref(:rejected_intake), false, true],
        ["with a pending intake", ref(:pending_intake), true, false],
      ]
    end

    with_them do
      let(:has_upload_token) { can_submit }

      include_examples "a found intake"
    end
  end

  shared_examples_for "non-privileged requests" do
    let(:can_review_submissions) { false }

    where(:case_name, :intake, :visible, :can_submit, :can_reset) do
      [
        ["with a rejected intake", ref(:rejected_intake), false, false, true],
        ["with a pending intake", ref(:pending_intake), true, true, false],
      ]
    end

    with_them do
      let(:has_upload_token) { visible }

      if params[:visible]
        include_examples "a found intake"
      else
        include_examples "a not found intake"
      end
    end
  end

  as_a_super_admin_user do
    include_examples "privileged requests"
  end

  as_an_admin_user do
    include_examples "privileged requests"
  end

  as_a_regular_user do
    include_examples "non-privileged requests"
  end

  as_an_anonymous_user do
    include_examples "non-privileged requests"
  end
end
