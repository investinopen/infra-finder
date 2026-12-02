# frozen_string_literal: true

Normalized::System.register_provider(:types) do
  start do
    normalized_type_yml = FrozenRecord::Base.base_path.join("normalized", "types.yml")

    type_names = YAML.load_file(normalized_type_yml).map { |type| type["name"].to_sym }.uniq

    name = Dry::Types["coercible.symbol"].enum(*type_names)

    register "types.names", type_names

    register "types.name", name
  end
end
