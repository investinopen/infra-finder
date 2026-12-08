# frozen_string_literal: true

RSpec.describe Discussions::SummarizeJob, type: :job do
  let_it_be(:discussion, refind: true) { FactoryBot.create(:discussion) }

  before do
    DiscussionSummary.delete_all
  end

  it "summarizes discussions idempotently" do
    expect do
      described_class.perform_now
    end.to change(DiscussionSummary, :count).by(1)

    expect do
      described_class.perform_now
    end.to keep_the_same(DiscussionSummary, :count)
  end
end
