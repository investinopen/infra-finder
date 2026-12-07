# frozen_string_literal: true

# @see SolutionProperty
class SolutionPropertyKind < Support::FrozenRecordHelpers::AbstractRecord
  include ActiveModel::Validations

  Matcher = SolutionProperties::Types.Instance(self).constructor do |value|
    case value
    when ::SolutionPropertyKind then value
    when ::SolutionProperties::Types::Kind
      ::SolutionPropertyKind.find(value.to_sym)
    else
      # simplecov:disable
      raise Dry::Types::CoercionError, "invalid solution property kind: #{value}"
      # simplecov:enable
    end
  end

  type_registry SolutionProperties::TypeRegistry

  schema!(types: SolutionProperties::TypeRegistry) do
    required(:kind).value(:kind)
    required(:assign_method).value(:assign_method)
    required(:diffable).value(:bool)
    required(:counts_when_empty).value(:bool)
    optional(:scalar_kind).maybe(:scalar_kind)
    required(:scalar).value(:bool)
    required(:standard).value(:bool)
    optional(:input_kind).maybe(:symbol)
    optional(:input_html).maybe(:hash)
    optional(:input_options).maybe(:hash)
    optional(:connection_mode).maybe(:connection_mode)
    required(:differ).value(:string)
  end

  calculates! :scalar do |record|
    record["scalar_kind"].present?
  end

  default_attributes!(
    assign_method: :write_attribute,
    counts_when_empty: true,
    diffable: false,
    differ: "UnknownDiff",
    input_kind: nil,
    input_html: {},
    input_options: {},
    standard: true
  )

  self.primary_key = :kind

  add_index :kind, unique: true
  add_index :assign_method
  add_index :standard

  scope :diffable, -> { where(diffable: true) }

  scope :standard, -> { where(standard: true) }

  scope :non_standard, -> { where(standard: false) }

  klass_name_pair! :accessor do
    "solution_properties/accessors/#{kind}".classify
  end

  # @param [{ String => Object}] record
  # @return [Symbol, nil]
  def input_kind_for(record)
    return input_kind if input_kind?

    case kind
    when :multi_option
      multi_option_input_kind_for(record)
    when :single_option
      single_option_input_kind_for(record)
    end
  end

  def input_html
    super.try(:symbolize_keys)
  end

  def input_options
    super.try(:symbolize_keys)
  end

  klass_name_pair! :diff do
    "::Solutions::Revisions::Diffs::#{differ}"
  end

  private

  # @param [{ String => Object}] _record
  # @return [Symbol, nil]
  def multi_option_input_kind_for(_record)
    :check_boxes
  end

  # @param [{ String => Object}] _record
  # @return [Symbol, nil]
  def single_option_input_kind_for(_record)
    :select
  end

  class << self
    # @return [<Symbol>]
    def non_standard_kinds
      non_standard.pluck(:kind)
    end

    # @return [<Symbol>]
    def standard_kinds
      standard.pluck(:kind)
    end
  end
end
