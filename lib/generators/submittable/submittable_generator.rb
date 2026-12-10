# frozen_string_literal: true

class SubmittableGenerator < Rails::Generators::NamedBase
  source_root File.expand_path("templates", __dir__)

  def setup!
    @kind = derive_kind

    @prefix = :"solution_#{kind}"

    @submittable_type = "solution_#{kind}".classify

    @base_table = prefix.to_s.tableize
    @foreign_key = :"#{prefix}_id"
    @quoted_submittable_type = ApplicationRecord.connection.quote(submittable_type)
    @submissions_table = :"#{prefix}_submissions"
    @transitions_table = :"#{prefix}_transitions"
  end

  def generate_refresh_query!
    template "refresh_submissions.sql.tt", "app/queries/#{base_table}/refresh_submissions.sql"
  end

  private

  def derive_kind
    case name
    in "draft" | "intake"
      name
    in "solution_draft" | "SolutionDraft"
      "draft"
    in "solution_intake" | "SolutionIntake"
      "intake"
    end
  end

  # @return ["draft", "intake"]
  attr_reader :kind

  # @return [Symbol]
  attr_reader :prefix

  # @return [Symbol]
  attr_reader :base_table

  # @return [Symbol]
  attr_reader :foreign_key

  # @return [String]
  attr_reader :quoted_submittable_type

  # @return [Symbol]
  attr_reader :submissions_table

  # @return [String]
  attr_reader :submittable_type

  # @return [Symbol]
  attr_reader :transitions_table
end
