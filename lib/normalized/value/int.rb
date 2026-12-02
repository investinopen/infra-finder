# frozen_string_literal: true

module Normalized
  module Value
    # A wrapper around a normalized int value.
    class Int < Abstract
      wraps! :int
    end
  end
end
