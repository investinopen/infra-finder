# frozen_string_literal: true

module Normalized
  module Value
    # A wrapper around a normalized user_kind value.
    class UserKind < Abstract
      wraps! :user_kind
    end
  end
end
