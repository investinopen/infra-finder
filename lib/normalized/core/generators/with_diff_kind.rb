# frozen_string_literal: true

module Normalized
  module Generators
    module WithDiffKind
      extend ActiveSupport::Concern

      include Normalized::Generators::Base

      private

      def diff_kind
        @diff_kind ||= normalized_type.diff_kind_klass
      end
    end
  end
end
