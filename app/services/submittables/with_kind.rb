# frozen_string_literal: true

module Submittables
  module WithKind
    extend ActiveSupport::Concern

    included do
      extend Dry::Core::ClassAttributes

      defines :submittable_kind, type: Types::Kind
      defines :submittable_parent_association, type: Types::Symbol
      defines :submittable_klass_name,
        :submission_klass_name,
        :submission_status_klass_name,
        type: Types::String

      defines :submittable_policy_klass,
        :submission_policy_klass,
        type: Types::Class
    end

    # @see ::Types::SubmittableKindType
    # @return [Submittables::Types::Kind]
    def submittable_kind = self.class.submittable_kind

    # @return [Symbol]
    def submittable_parent_association = self.class.submittable_parent_association

    # @return [Class(Submittable)]
    def submittable_klass = self.class.submittable_klass

    # @return [String]
    def submittable_klass_name = self.class.submittable_klass_name

    # @return [Class(Submission)]
    def submission_klass = self.class.submission_klass

    # @return [String]
    def submission_klass_name = self.class.submission_klass_name

    # @return [Class(SubmissionStatus)]
    def submission_status_klass = self.class.submission_status_klass

    # @return [String]
    def submission_status_klass_name = self.class.submission_status_klass_name

    # @return [Class(SubmittablePolicy)]
    def submittable_policy_klass = self.class.submittable_policy_klass

    # @return [Class(SubmissionPolicy)]
    def submission_policy_klass = self.class.submission_policy_klass

    module ClassMethods
      # @param ["draft", "intake"] kind
      # @return [void]
      def submittable_as!(kind)
        submittable_kind kind.to_s

        submittable_parent_association :"solution_#{kind}"

        submittable_klass_name "solution_#{kind}".classify
        submission_klass_name "solution_#{kind}_submission".classify
        submission_status_klass_name "solution_#{kind}_submission_status".classify

        submittable_policy_klass "#{submittable_klass_name}Policy".constantize
        submission_policy_klass "#{submission_klass_name}Policy".constantize
      end

      # @return [Arel::Table]
      def submission_arel = submission_klass.arel_table

      # @return [Class(Submission)]
      def submission_klass = submission_klass_name.constantize

      # @return [Arel::Table]
      def submission_status_arel = submission_status_klass.arel_table

      # @return [Class(SubmissionStatus)]
      def submission_status_klass = submission_status_klass_name.constantize

      # @return [Arel::Table]
      def submittable_arel = submittable_klass.arel_table

      # @return [Class(Submittable)]
      def submittable_klass = submittable_klass_name.constantize
    end
  end
end
