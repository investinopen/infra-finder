# frozen_string_literal: true

module Normalized
  module Serialization
    class Inline < ::Lutaml::Model::Type::String
      include Wrapped

      wraps! :inline
    end
  end
end
