# frozen_string_literal: true

class InvitationsController < ApplicationController
  allow_unauthenticated_access

  def show
    membership = Membership.find_by_token_for(:invitation, params[:token])

    if membership
      membership.accept!
      start_session(membership.user) unless authenticated?
      redirect_to wine_club_path(membership.wine_club), notice: "Welcome to #{membership.wine_club.name}!"
    else
      redirect_to new_session_path, alert: "Invalid or expired invitation."
    end
  end
end
