# frozen_string_literal: true

Normalized::System.register_provider(:coercion) do
  start do
    Normalized::Coercion.class_eval do
      register "money", Normalized::Coercion::Money.new

      namespace :strings do
        ::Normalized::Type.stringifiers.each do |type|
          register type.name, type.stringifier_klass.new
        end
      end
    end

    register "coercion", Normalized::Coercion
  end
end
