# frozen_string_literal: true

module Diffs
  # @note This module is used to provide coercion methods for different normalized types.
  # @!generator normalized:types
  module Coercion
    # @return [::Diffs::Kinds::Abstract]
    def of(name, old, new, **) = __send__(name, old, new, **)

    # @return [::Diffs::Kinds::Boolean]
    def boolean(old, new, **) = ::Diffs::Kinds::Boolean.new(old, new, **)

    # @return [::Diffs::Kinds::Blurb]
    def blurb(old, new, **) = ::Diffs::Kinds::Blurb.new(old, new, **)

    # @return [::Diffs::Kinds::Email]
    def email(old, new, **) = ::Diffs::Kinds::Email.new(old, new, **)

    # @return [::Diffs::Kinds::Inline]
    def inline(old, new, **) = ::Diffs::Kinds::Inline.new(old, new, **)

    # @return [::Diffs::Kinds::Int]
    def int(old, new, **) = ::Diffs::Kinds::Int.new(old, new, **)

    # @return [::Diffs::Kinds::Money]
    def money(old, new, **) = ::Diffs::Kinds::Money.new(old, new, **)

    # @return [::Diffs::Kinds::Name]
    def name_diff(old, new, **) = ::Diffs::Kinds::Name.new(old, new, **)

    # @return [::Diffs::Kinds::URL]
    def url(old, new, **) = ::Diffs::Kinds::URL.new(old, new, **)

    # @return [::Diffs::Kinds::UserKind]
    def user_kind(old, new, **) = ::Diffs::Kinds::UserKind.new(old, new, **)
  end
end
