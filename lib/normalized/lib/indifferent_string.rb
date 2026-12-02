# frozen_string_literal: true

module Normalized
  # A case-insensitive string.
  class IndifferentString < DelegateClass(::String)
    include Support::Typing

    # @param [#to_s] str
    def initialize(str)
      actual = str.to_s.freeze

      super(actual)

      @_cmp = actual.downcase.freeze
      @hash = @_cmp.hash

      freeze
    end

    # @return [Integer]
    attr_reader :hash

    def [](*) = self.class.new(__getobj__[*])

    # @param [#to_str] other
    # @return [Integer, nil]
    def <=>(other)
      return nil unless other.respond_to?(:to_str)

      other_cmp = cmp_for(other)

      @_cmp <=> other_cmp
    end

    def ==(other) = other.respond_to?(:to_str) && _cmp.casecmp?(other.to_str)

    def eql?(other) = other.kind_of?(IndifferentString) && _cmp == other._cmp

    def include?(other) = other.respond_to?(:to_str) && _cmp.include?(cmp_for(other))

    def to_str = __getobj__

    alias to_s to_str

    protected

    # @param [#to_str] other
    # @return [String]
    def cmp_for(other)
      return other._cmp if other.kind_of?(IndifferentString)

      other.to_str.downcase
    end

    attr_reader :_cmp
  end
end
