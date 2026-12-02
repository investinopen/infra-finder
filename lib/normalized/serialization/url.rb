# frozen_string_literal: true

module Normalized
  module Serialization
    class URL < ::Lutaml::Model::Type::String
      include Wrapped

      wraps! :url
    end
  end
end
