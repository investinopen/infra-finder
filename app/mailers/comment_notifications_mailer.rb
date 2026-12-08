# frozen_string_literal: true

class CommentNotificationsMailer < ApplicationMailer
  before_action :extract_common_params!

  default subject: -> { t(".subject", description: @description) },
    to: -> { @recipient.email }

  def created
    mail
  end

  private

  # @return [void]
  def extract_common_params!
    @comment = params.fetch(:comment)
    @commentable = @comment.commentable
    @recipient = @user = params.fetch(:recipient)

    @description = display_name_for(@commentable)

    @view_url = view_url_for(@comment)
  end

  # @param [Comment] comment
  def view_url_for(comment)
    anchor = "comment_#{comment.id}"

    admin_show_url_for(comment.commentable, anchor:)
  end
end
