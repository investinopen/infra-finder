# frozen_string_literal: true

module Submittables
  # Types related to {Submittables}s and their associated models.
  module Types
    extend Support::Typespace

    Kind = ApplicationRecord.dry_pg_enum("submittable_kind")
  end
end
