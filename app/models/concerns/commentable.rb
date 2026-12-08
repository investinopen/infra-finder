# frozen_string_literal: true

# A record that admins and editors can leave {Comment}s on.
module Commentable
  extend ActiveSupport::Concern

  extend DefinesMonadicOperation
  extend Support::Typing

  included do
    has_many :discussions, as: :commentable, inverse_of: :commentable, dependent: :delete_all
    has_many :comments, as: :commentable, inverse_of: :commentable, dependent: :delete_all
    has_one :discussion_summary, as: :commentable, inverse_of: :commentable, dependent: :delete

    after_create :prepare_discussion_summary!
  end

  monadic_operation! def fetch_discussion(property_reference: nil)
    call_operation("discussions.fetch", commentable: self, property_reference:)
  end

  private

  # @return [void]
  def prepare_discussion_summary!
    create_discussion_summary! unless discussion_summary
  end
end
