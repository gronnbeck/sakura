# frozen_string_literal: true

class MagicLinkMailer < ApplicationMailer
  def login_link(user)
    @url = session_url(token: user.generate_token_for(:magic_link))
    mail to: user.email_address, subject: "Your Sakura login link"
  end
end
