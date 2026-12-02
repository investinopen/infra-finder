# frozen_string_literal: true

module Diffs
  # Types related to changesets / differentials and their associated models.
  module Types
    extend Support::Typespace

    KIND_NAMES = %i[
      boolean
      blurb
      inline
      user_kind
    ].freeze

    KindName = Coercible::Symbol.enum(*KIND_NAMES)

    FieldName = Symbol.constrained(filled: true)
  end
end
