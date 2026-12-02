# frozen_string_literal: true

module Normalized
  module Serialization
    class Blurb < ::Lutaml::Model::Type::String
      include Wrapped

      wraps! :blurb
    end
  end
end
