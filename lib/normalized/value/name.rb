# frozen_string_literal: true

module Normalized
  module Value
    # A wrapper around a normalized name value.
    class Name < Abstract
      wraps! :name
    end
  end
end
