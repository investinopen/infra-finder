# frozen_string_literal: true

module SolutionProperties
  module Types
    include Dry.Types

    extend Support::EnhancedTypes

    INPUT_TYPES = %w[
      boolean
      integer
      money
      multiselect
      select
      none
      text
      url
    ].freeze

    ValidYear = Integer.constrained(gteq: 1800) | String.constrained(format: /\A\d{4}\z/)

    YearToDate = Instance(::Date).constructor do |value|
      case value
      when ::Date then value
      when ValidYear then Params::Date["#{value}-01-01"]
      when Params::Date then value
      else
        # simplecov:disable
        raise Dry::Types::CoercionError, "invalid date: #{value.inspect}"
        # simplecov:enable
      end
    end

    AnyDate = Params::Date | YearToDate

    AdminRenderMode = Coercible::Symbol.enum(:show, :form)

    AssignMethod = Coercible::Symbol.enum(:write_attribute, :direct_write)

    AssignmentKind = Coercible::Symbol.enum(:attachment, :standard)

    AttributeName = Coercible::Symbol

    CSVHeader = Coercible::String

    CSVRow = Instance(::CSV::Row)

    CSVStrategy = Coercible::Symbol.default(:v2).enum(:v2, :eoi, :intake).fallback(:v2)

    EnumType = Coercible::Symbol.enum(
      :financial_numbers_publishability,
      :implementation_status,
      :pricing_implementation_status,
      :publication
    )

    Field = Coercible::Symbol

    Fields = Coercible::Array.of(Coercible::Symbol)

    HiddenEnum = Coercible::String.enum("financial")

    HiddenValue = Params::Bool | HiddenEnum

    HiddenRule = Coercible::Symbol.enum(:show_hidden?, :show_financials?)

    HiddenRuleValue = HiddenRule.optional.constructor do |value|
      case value
      in HiddenRule then value
      in true then :show_hidden?
      in "financial" then :show_financials?
      else
        nil
      end
    end

    Input = Coercible::String.default("none").enum(*INPUT_TYPES).fallback("none")

    Kind = Coercible::Symbol.enum(
      :attachment,
      :blurb,
      :boolean,
      :contact,
      :date,
      :email,
      :enum,
      :implementation,
      :implementation_enum,
      :implementation_property,
      :integer,
      :money,
      :multi_option,
      :other_option,
      :single_option,
      :string,
      :store_model_input,
      :store_model_list,
      :tag_list,
      :timestamp,
      :url,
    )

    Owner = Coercible::String

    ValueKind = ::Types::SolutionPropertyValueKindType.dry_type

    # Re-mapped scalar kinds for GraphQL.
    SCALAR_KINDS = %w[
      boolean
      contact
      date
      datetime
      email
      image
      integer
      money
      string
      text
      url
      year
    ].freeze

    ScalarKind = Coercible::String.enum(*SCALAR_KINDS)

    SolutionKind = ApplicationRecord.dry_pg_enum(:solution_kind, symbolize: true)

    SourceKind = ControlledVocabularies::Types::SourceKind

    User = ModelInstance("User")
  end
end
