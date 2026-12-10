# frozen_string_literal: true

module SubmissionReviews
  module Authorized
    extend ActiveSupport::Concern

    def policy_class = self.class.policy_class

    module ClassMethods
      def policy_class = ::SubmissionReviewPolicy
    end
  end
end
