# frozen_string_literal: true

module Discussions
  class SummarizeJob < ApplicationJob
    queue_as :maintenance

    # @return [void]
    def perform
      call_operation!("discussions.summarize")
    end
  end
end
