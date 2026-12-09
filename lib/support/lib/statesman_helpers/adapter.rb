# frozen_string_literal: true

module Support
  module StatesmanHelpers
    class Adapter < ::Statesman::Adapters::ActiveRecord
      private

      def default_transition_attributes(from, to, metadata)
        super.tap do |attributes|
          if @transition_class.has_attribute?(:from_duration)
            attributes[:from_duration] = next_from_duration
          end
        end
      end

      # @return [ActiveSupport::Duration, nil]
      def next_from_duration
        return unless last

        diff = Time.current - last.created_at

        return if diff <= 0

        ActiveSupport::Duration.build(diff)
      end
    end
  end
end
