# frozen_string_literal: true

module Diffs
  module Kinds
    # @see ::Types::Diffable::UserKindType
    # @see ::Users::Types::Kind
    class UserKind < Abstract
      wraps! :user_kind
    end
  end
end
