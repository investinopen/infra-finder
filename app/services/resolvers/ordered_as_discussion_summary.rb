# frozen_string_literal: true

module Resolvers
  # A concern for resolvers that order {DiscussionSummary} with {::Types::DiscussionSummaryOrderType}.
  module OrderedAsDiscussionSummary
    extend ActiveSupport::Concern

    include ::Resolvers::AbstractOrdering

    included do
      orders_with! ::Types::DiscussionSummaryOrderType, default: "DEFAULT"
    end

    def apply_order_with_last_commented(scope)
      scope.lazily_order(:last_commented_at, :desc).in_default_order
    end

    def apply_order_with_last_resolved(scope)
      scope.lazily_order(:last_resolved_at, :desc).in_default_order
    end

    def apply_order_with_last_reopened(scope)
      scope.lazily_order(:last_reopened_at, :desc).in_default_order
    end
  end
end
