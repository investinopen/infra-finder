# frozen_string_literal: true

module Normalized
  module Value
    # A wrapper around a normalized url value.
    class URL < Abstract
      wraps! :url
    end
  end
end
