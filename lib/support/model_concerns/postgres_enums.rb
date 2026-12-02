# frozen_string_literal: true

# A method for working with postgres enums that is cleaner than
# the default approach of Rails' `enum` method. We always want
# string values, not numeric.
module PostgresEnums
  extend ActiveSupport::Concern

  # A pattern for recognizing enum creation statements in structure.sql
  POSTGRES_ENUM_PATTERN = /
  (?<stmt>CREATE\s+TYPE\s+(?:"?(?<schema>\w+)"?\.)"?(?<enum>\S+)"?\s+AS\s+ENUM\s+\((?<values>[^)]+?)\))
  /xm

  class << self
    # @param [#to_s] enum_name
    # @param [String, Symbol] default
    # @param [Boolean] symbolize
    # @return [Dry::Types::Type]
    def dry_type(enum_name, default: nil, symbolize: false)
      values = values(enum_name)

      dry_base_type(symbolize:).then do |type|
        if default.present? && default.in?(values)
          type.default(default.freeze)
        else
          type
        end
      end.then do |type|
        type.enum(*Support::GlobalTypes::Coercible::Array.of(type)[values])
      end
    rescue KeyError
      # simplecov:disable
      # During migrations, etc. Allow any string or symbol.
      dry_base_type(symbolize:)
      # simplecov:enable
    end

    # @return [ActiveSupport::HashWithIndifferentAccess{ #to_s => <String> }]
    def definitions
      @definitions ||= fetch_definitions
    end

    # @return [void]
    def reload!
      @definitions = fetch_definitions
    end

    # @param [#to_s] enum_name
    # @return [<String>]
    def select_options(enum_name, sort_alpha: false, skip: [])
      skips = Array(skip).compact_blank.map(&:to_s)

      values = values(enum_name).without(skips)

      values = values.sort if sort_alpha

      scope = "pg_enums.#{enum_name}"

      values.map do |value|
        [I18n.t(value, scope:, default: value.titleize), value]
      end
    rescue KeyError
      # simplecov:disable
      # During migrations, etc. Provide an empty set of options.
      Dry::Core::Constants::EMPTY_ARRAY
      # simplecov:enable
    end

    # @param [#to_s] enum_name
    # @return [<String>]
    def values(enum_name) = definitions.fetch(enum_name)

    private

    # @param [Boolean] symbolize
    def dry_base_type(symbolize: false)
      symbolize ? Support::GlobalTypes::Coercible::Symbol : Support::GlobalTypes::Coercible::String
    end

    # @api private
    # @return [ActiveSupport::HashWithIndifferentAccess{ #to_s => <String> }]
    def fetch_definitions
      schema = Rails.root.join("db/structure.sql").read

      results = schema.scan POSTGRES_ENUM_PATTERN

      results.map(&:first).each_with_object({}.with_indifferent_access) do |statement, defs|
        parsed = PgQuery.parse statement

        create_enum = parsed.tree.stmts[0].stmt.create_enum_stmt

        enum_name = create_enum.type_name[1].string.sval

        values = create_enum.vals.map { |val| val.string.sval }

        defs[enum_name] = values
      end.freeze
    end
  end

  class Railtie < Rails::Railtie
    config.to_prepare do
      PostgresEnums.reload!
    end
  end

  module ClassMethods
    def dry_pg_enum(...) = PostgresEnums.dry_type(...)

    # @return [void]
    def pg_enum!(attr_name, as:, **options)
      values = pg_enum_values(as).to_h { |v| [v, v] }

      enum attr_name, values, **options
    rescue KeyError
      # simplecov:disable
      warn "Skipping enum definition for #{model_name}##{attr_name} (#{as.inspect}), not found, may be in migration"
      # simplecov:enable
    end

    def pg_enum_select_options(...) = PostgresEnums.select_options(...)

    def pg_enum_values(...) = PostgresEnums.values(...)
  end
end
