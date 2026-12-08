# frozen_string_literal: true

class PropertyReference < ApplicationRecord
  include Dry::Core::Memoizable

  pg_enum! :kind, as: :property_reference_kind, default: "unknown", suffix: :kind

  pg_enum! :status, as: :property_reference_status, default: "unknown"

  attribute :value_type, ::PropertyReferences::ValueType.to_type

  has_many :discussions, inverse_of: :property_reference, dependent: :restrict_with_error

  has_many :comments, inverse_of: :property_reference, dependent: :restrict_with_error

  scope :in_default_order, -> { order(status: :asc, position: :asc) }

  validates :name, uniqueness: true

  before_validation :detect_status!

  # @return [String, nil]
  def active_name = active? ? name : nil

  # @return [String, nil]
  def orphaned_name = orphaned? ? name : nil

  # @return [SolutionProperty, nil]
  def property
    detect_status! unless defined?(@property)

    @property
  end

  private

  # @return [void]
  def detect_status!
    @property = SolutionProperty.find(name)
  rescue FrozenRecord::RecordNotFound
    @property = nil

    self.status = "orphaned"
  else
    self.status = "active"
  end

  class << self
    def default_order_expression(direction: "asc")
      [
        arel_table[:status].send(direction).nulls_first,
        arel_table[:position].send(direction).nulls_first,
      ]
    end
  end
end
