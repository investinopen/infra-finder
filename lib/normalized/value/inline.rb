# frozen_string_literal: true

module Normalized
  module Value
    # A wrapper around a normalized inline value.
    class Inline < Abstract
      wraps! :inline
    end
  end
end
