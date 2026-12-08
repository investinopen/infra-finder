# frozen_string_literal: true

module Admin
  module Types
    include Dry.Types

    extend Support::EnhancedTypes

    Comment = ModelInstance("Comment")

    MutationVerb = Coercible::Symbol.enum(:create, :update, :destroy)
  end
end
