# frozen_string_literal: true

RSpec.describe "Query.submissionReviews", type: :request, graphql: true do
  let_it_be(:provider, refind: true) { FactoryBot.create(:provider, name: "Test Provider") }
  let_it_be(:solution, refind: true) { FactoryBot.create(:solution, provider:) }
  let_it_be(:approved_draft, refind: true) do
    draft = Timecop.freeze(3.days.ago) do
      Solutions::Validations.skip_editor_validations! do
        solution.create_draft!.tap(&:request_review!)
      end
    end

    Timecop.freeze(1.day.ago) do
      Solutions::Validations.skip_editor_validations! do
        draft.approve!
      end
    end

    draft
  end

  let_it_be(:waiting_draft, refind: true) do
    Timecop.freeze(2.days.ago) do
      Solutions::Validations.skip_editor_validations! do
        solution.create_draft!.tap(&:request_review!)
      end
    end
  end

  let_it_be(:pending_draft, refind: true) do
    Timecop.freeze(1.day.ago) do
      solution.create_draft!
    end
  end

  let_it_be(:query) do
    <<~GRAPHQL
    query reviewSubmissionsQuery($draftSince: ISO8601DateTime, $intakeSince: ISO8601DateTime) {
      canReviewSubmissions {
        ... AuthorizationResultFragment
      }

      submissionReviews {
        draft(since: $draftSince) {
          ... SubmissionReviewSummaryFragment
        }

        intake(since: $intakeSince) {
          ... SubmissionReviewSummaryFragment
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

    fragment SubmissionReviewSummaryFragment on SubmissionReviewSummary {
      kind
      since

      firstSubmittedAt
      lastSubmittedAt

      inReviewCount
      inReviewResolvedDuration

      waitDuration
      overallWaitDuration
    }
    GRAPHQL
  end

  let(:intake_since) { nil }
  let(:draft_since) { nil }

  let(:graphql_variables) { { draft_since:, intake_since:, } }

  let(:expected_draft_in_review_count) { 1 }

  let(:expected_intake_in_review_count) { 0 }

  let(:authorized_shape) do
    gql.query do |q|
      q.auth_results(can_review_submissions: true)

      q.prop :submission_reviews do |sr|
        sr.prop :draft do |draft|
          draft[:kind] = "DRAFT"

          if draft_since.present?
            draft[:since] = draft_since.iso8601
            draft[:in_review_resolved_duration] = nil
          else
            draft[:since] = nil
            draft[:in_review_resolved_duration] = approved_draft.submission.in_review_duration.iso8601
          end

          draft[:first_submitted_at] = waiting_draft.submission.first_submitted_at.iso8601

          draft[:last_submitted_at] = waiting_draft.submission.submitted_at.iso8601

          draft[:in_review_count] = expected_draft_in_review_count
        end

        sr.prop :intake do |intake|
          intake[:kind] = "INTAKE"

          if intake_since.present?
            intake[:since] = intake_since.iso8601
          else
            intake[:since] = nil
          end

          intake[:in_review_count] = expected_intake_in_review_count

          intake[:first_submitted_at] = nil

          intake[:last_submitted_at] = nil

          intake[:in_review_resolved_duration] = be_blank
        end
      end
    end
  end

  let(:unauthorized_shape) do
    gql.query do |q|
      q.auth_results(can_review_submissions: false)

      q[:submission_reviews] = nil
    end
  end

  shared_examples_for "an authorized request" do
    where(:case_name, :draft_since, :intake_since) do
      [
        ["all time", nil, nil],
        ["with a draft since value", 1.day.ago, nil],
        ["with an intake since value", nil, 1.day.ago],
      ]
    end

    with_them do
      it "summarizes statistics" do
        expect_request! do |req|
          req.data! authorized_shape
        end
      end
    end
  end

  shared_examples_for "an unauthorized request" do
    where(:case_name, :draft_since, :intake_since) do
      [
        ["all time", nil, nil],
        ["with a draft since value", 1.day.ago, nil],
        ["with an intake since value", nil, 1.day.ago],
      ]
    end

    with_them do
      it "does not allow any summarization" do
        expect_request! do |req|
          req.data! unauthorized_shape
        end
      end
    end
  end

  as_a_super_admin_user do
    include_examples "an authorized request"
  end

  as_an_admin_user do
    include_examples "an authorized request"
  end

  as_an_editor_user do
    include_examples "an unauthorized request"
  end

  as_a_regular_user do
    include_examples "an unauthorized request"
  end

  as_an_anonymous_user do
    include_examples "an unauthorized request"
  end
end
