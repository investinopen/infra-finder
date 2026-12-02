# frozen_string_literal: true

module Normalized
  module Generators
    module Base
      extend ActiveSupport::Concern

      private

      def base_klass_name = normalized_type.base_klass_name

      def normalized_type
        @normalized_type ||= Normalized::Type.find name.to_sym
      end

      def nullable = normalized_type.nullable

      alias nullable? nullable

      def maybe_generate!(klass_name, template_name, path)
        klass_name.constantize
      rescue NameError
        template template_name, path

        require Rails.root.join(path)

        klass_name.constantize
      end

      # @return [String]
      def wraps_type!
        <<~RUBY.strip
        wraps! #{normalized_type.name.inspect}
        RUBY
      end
    end
  end
end
