# frozen_string_literal: true

RSpec.describe ::Filtering::Scopes::DiscussionSummaries, type: :filter_scope do
  include_examples "filter scope default tests"

  let_it_be(:solution_1) { FactoryBot.create(:solution) }
  let_it_be(:solution_2) { FactoryBot.create(:solution) }
  let_it_be(:provider) { FactoryBot.create(:provider) }
  let_it_be(:user) { FactoryBot.create(:user) }
  let_it_be(:pending_discussion) { solution_1.fetch_discussion! }
  let_it_be(:resolved_discussion) do
    solution_2.fetch_discussion!.tap do |discussion|
      discussion.resolve!
      discussion.summarize!
    end
  end
  let_it_be(:summary_1, refind: true) { solution_1.reload_discussion_summary }
  let_it_be(:summary_2, refind: true) { solution_2.reload_discussion_summary }
  let_it_be(:provider_summary) { provider.reload_discussion_summary }
  let_it_be(:user_summary) { user.reload_discussion_summary }

  context "when filtering by active" do
    let_filter_arg!(:active_filter, key: :active) { true }

    it "includes only active discussion summaries" do
      expect_running.to include(summary_1).and(exclude(summary_2, provider_summary, user_summary))
    end
  end

  context "when filtering by state" do
    let_filter_arg!(:state_filter, key: :state) { ["resolved"] }

    it "includes only discussion summaries in the specified state" do
      expect_running.to include(summary_2).and(exclude(summary_1, provider_summary, user_summary))
    end
  end

  context "when filtering by commentable" do
    let_filter_arg!(:commentable_filter, key: :commentable) { [solution_1] }

    it "includes only discussion summaries for the specified commentable" do
      expect_running.to include(summary_1).and(exclude(summary_2, provider_summary, user_summary))
    end
  end

  context "when filtering by target" do
    let_filter_arg!(:target_filter, key: :target) { ["solution"] }

    it "includes only discussion summaries with the specified target" do
      expect_running.to include(summary_1, summary_2).and(exclude(provider_summary, user_summary))
    end
  end

  %i[last_commented_at last_resolved_at last_reopened_at].each do |timestamp|
    context "when filtering by #{timestamp}" do
      before do
        summary_1.update!(timestamp => 2.days.ago)
        summary_2.update!(timestamp => 1.day.ago)
      end

      let_filter_arg!(:timestamp_filter, key: timestamp) { { gteq: 1.5.days.ago.iso8601 } }

      it "includes only discussion summaries with #{timestamp} after the specified time" do
        expect_running.to include(summary_2).and(exclude(summary_1, provider_summary, user_summary))
      end
    end
  end

  context "when filtering by timestamps" do
    before do
      summary_1.update!(created_at: 2.days.ago, updated_at: 1.day.ago)
      summary_2.update!(created_at: 1.day.ago, updated_at: Time.current)
    end

    context "with created_at filter" do
      let_filter_arg!(:created_at_filter, key: :created_at) { { gteq: 1.5.days.ago.iso8601 } }

      it "includes only discussion summaries created after the specified time" do
        expect_running.to include(summary_2).and(exclude(summary_1))
      end
    end

    context "with updated_at filter" do
      let_filter_arg!(:updated_at_filter, key: :updated_at) { { lt: 12.hours.ago.iso8601 } }

      it "includes only discussion summaries updated before the specified time" do
        expect_running.to include(summary_1).and(exclude(summary_2))
      end
    end
  end
end
