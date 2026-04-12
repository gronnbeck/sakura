# frozen_string_literal: true

class AttendancesController < ApplicationController
  before_action :set_wine_club
  before_action :set_meetup
  before_action :require_membership
  before_action :require_upcoming

  def create
    attendance = @meetup.attendances.find_or_initialize_by(user: Current.user)
    attendance.update!(status: params[:status] || "going")
    redirect_to wine_club_meetup_path(@wine_club, @meetup)
  end

  def destroy
    @meetup.attendances.find_by(user: Current.user)&.destroy
    redirect_to wine_club_meetup_path(@wine_club, @meetup)
  end

  private

  def set_wine_club
    @wine_club = WineClub.find(params[:wine_club_id])
  end

  def set_meetup
    @meetup = @wine_club.meetups.find(params[:meetup_id])
  end

  def require_membership
    redirect_to wine_clubs_path, alert: "Access denied." unless @wine_club.member?(Current.user)
  end

  def require_upcoming
    redirect_to wine_club_meetup_path(@wine_club, @meetup), alert: "This meetup has passed." if @meetup.past?
  end
end
