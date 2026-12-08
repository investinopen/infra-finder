# frozen_string_literal: true

module Queries
  # Types related to {Queries}s and their associated models.
  module Types
    extend Support::Typespace

    Namespace = Coercible::String.optional

    Name = Coercible::String.constrained(filled: true)

    Source = String.constrained(filled: true)
  end
end
