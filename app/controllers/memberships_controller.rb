# frozen_string_literal: true

class MembershipsController < ApplicationController
  before_action :set_wine_club
  before_action :require_admin

  def create
    user = User.find_or_create_by!(email_address: params[:email_address])
    membership = @wine_club.memberships.find_or_initialize_by(user: user)

    if membership.new_record?
      membership.save!
      InvitationMailer.invite(membership).deliver_later
      redirect_to @wine_club, notice: "Invitation sent to #{user.email_address}."
    elsif membership.invited?
      InvitationMailer.invite(membership).deliver_later
      redirect_to @wine_club, notice: "Invitation re-sent to #{user.email_address}."
    else
      redirect_to @wine_club, alert: "#{user.email_address} is already a member."
    end
  end

  def destroy
    membership = @wine_club.memberships.find(params[:id])

    if membership.user == Current.user
      redirect_to @wine_club, alert: "You can't remove yourself."
    else
      membership.destroy
      redirect_to @wine_club, notice: "Member removed."
    end
  end

  private

  def set_wine_club
    @wine_club = WineClub.find(params[:wine_club_id])
  end

  def require_admin
    redirect_to wine_clubs_path, alert: "Access denied." unless @wine_club.admin?(Current.user)
  end
end
