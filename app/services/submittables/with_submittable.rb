# frozen_string_literal: true

module Submittables
  module WithSubmittable
    extend ActiveSupport::Concern

    include Submittables::WithKind

    # @return [SolutionDraft, SolutionIntake]
    def submittable = __send__(submittable_parent_association)
  end
end
