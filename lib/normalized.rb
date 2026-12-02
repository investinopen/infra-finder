# frozen_string_literal: true

require_relative "support/system"

module Normalized
  # @abstract
  class Error < StandardError; end

  class IncompatibleValueError < Error; end

  module Coercion
    extend Dry::Core::Container::Mixin
  end

  module Serialization
    extend Dry::Core::Container::Mixin
  end

  module WithInflector
    extend ActiveSupport::Concern

    # @return [Dry::Inflector]
    def inflector = self.class.inflector

    module ClassMethods
      # @return [Dry::Inflector]
      def inflector = Normalized::System.inflector
    end
  end

  class Railtie < ::Rails::Railtie; end
end

require_relative "normalized/system"
require_relative "normalized/diffs"

Normalized::System.start :types

Normalized::System.start :coercion

Normalized::System.start :serialization

Normalized::System.finalize!
