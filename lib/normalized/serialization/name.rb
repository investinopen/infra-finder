# frozen_string_literal: true

module Normalized
  module Serialization
    class Name < ::Lutaml::Model::Type::String
      include Wrapped

      wraps! :name
    end
  end
end
