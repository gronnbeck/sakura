# frozen_string_literal: true

class MeetupsController < ApplicationController
  before_action :set_wine_club
  before_action :require_membership

  def index
    meetups = params[:filter] == "past" ? @wine_club.meetups.past : @wine_club.meetups.upcoming
    filter = params[:filter] == "past" ? :past : :upcoming
    render Views::Meetups::Index.new(wine_club: @wine_club, meetups:, filter:)
  end

  def show
    meetup = @wine_club.meetups.find(params[:id])
    authorize meetup
    attendance = meetup.attendances.find_by(user: Current.user)
    going = meetup.attendances.going.includes(:user)
    can_edit = MeetupPolicy.new(Current.user, meetup).update?
    all_wines = meetup.meetup_wines.includes(:wine, :user)
    render Views::Meetups::Show.new(
      wine_club: @wine_club, meetup:, attendance:, going:,
      can_edit:, all_wines:
    )
  end

  def new
    render Views::Meetups::New.new(wine_club: @wine_club, meetup: Meetup.new)
  end

  def edit
    meetup = @wine_club.meetups.find(params[:id])
    authorize meetup
    render Views::Meetups::Edit.new(wine_club: @wine_club, meetup:)
  end

  def update
    meetup = @wine_club.meetups.find(params[:id])
    authorize meetup
    if meetup.update(meetup_params)
      redirect_to wine_club_meetup_path(@wine_club, meetup), notice: "Meetup updated."
    else
      render Views::Meetups::Edit.new(wine_club: @wine_club, meetup:), status: :unprocessable_entity
    end
  end

  def taste
    meetup = @wine_club.meetups.find(params[:id])
    authorize meetup, :show?
    wines = meetup.meetup_wines.includes(:wine, :user).order(:id)
    my_notes = TastingNote.where(meetup_wine: wines, user: Current.user).index_by(&:meetup_wine_id)
    render Views::Meetups::Taste.new(wine_club: @wine_club, meetup:, wines:, my_notes:)
  end

  def create
    meetup = @wine_club.meetups.build(meetup_params)
    meetup.creator = Current.user

    if meetup.save
      meetup.meetup_hosts.create!(user: Current.user)
      redirect_to wine_club_meetups_path(@wine_club), notice: "Meetup created."
    else
      render Views::Meetups::New.new(wine_club: @wine_club, meetup:), status: :unprocessable_entity
    end
  end

  private

  def set_wine_club
    @wine_club = WineClub.find(params[:wine_club_id])
  end

  def require_membership
    redirect_to wine_clubs_path, alert: "Access denied." unless @wine_club.member?(Current.user)
  end

  def meetup_params
    params.expect(meetup: [ :title, :location, :description, :starts_at ])
  end
end
