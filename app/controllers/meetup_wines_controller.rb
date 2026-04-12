# frozen_string_literal: true

class MeetupWinesController < ApplicationController
  before_action :set_wine_club
  before_action :set_meetup
  before_action :require_membership
  before_action :require_upcoming

  def create
    wine = Wine.find_or_create_by!(name: params[:wine_name].strip) do |w|
      w.region = params[:wine_region]&.strip.presence
      w.grape = params[:wine_grape]&.strip.presence
      w.vintage = params[:wine_vintage].presence
    end

    @meetup.meetup_wines.find_or_create_by!(user: Current.user, wine: wine)
    redirect_to wine_club_meetup_path(@wine_club, @meetup), notice: "Wine added."
  end

  def destroy
    meetup_wine = @meetup.meetup_wines.find(params[:id])
    redirect_to wine_club_meetup_path(@wine_club, @meetup), alert: "Not yours." and return unless meetup_wine.user == Current.user

    meetup_wine.destroy
    redirect_to wine_club_meetup_path(@wine_club, @meetup), notice: "Wine removed."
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
