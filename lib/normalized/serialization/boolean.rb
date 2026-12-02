# frozen_string_literal: true

module Normalized
  module Serialization
    class Boolean < ::Lutaml::Model::Type::String
      include Wrapped

      wraps! :boolean
    end
  end
end
