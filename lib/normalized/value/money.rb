# frozen_string_literal: true

module Normalized
  module Value
    # A wrapper around a normalized money value.
    class Money < Abstract
      wraps! :money
    end
  end
end
