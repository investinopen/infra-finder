# frozen_string_literal: true

module Normalized
  module Value
    # A wrapper around a normalized blurb value.
    class Blurb < Abstract
      wraps! :blurb
    end
  end
end
