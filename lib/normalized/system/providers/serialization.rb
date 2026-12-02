# frozen_string_literal: true

Normalized::System.register_provider(:serialization) do
  start do
    Normalized::Type.each do |type|
      Normalized::Serialization.register type.name, -> { type.serializer_klass }, memoize: true
    end

    register "serialization", Normalized::Serialization
  end
end
