# frozen_string_literal: true

module Submissions
  # Types related to {Submissions}s and their associated models.
  module Types
    extend Support::Typespace

    SubmittableKind = ::Submittables::Types::Kind

    RefreshInput = SubmittableKind | ::Submittable::Type
  end
end
