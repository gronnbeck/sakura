# frozen_string_literal: true

class InvitationMailer < ApplicationMailer
  def invite(membership)
    @wine_club = membership.wine_club
    @url = invitation_url(token: membership.generate_token_for(:invitation))

    mail to: membership.user.email_address,
         subject: "You're invited to #{@wine_club.name} on Sakura"
  end
end
