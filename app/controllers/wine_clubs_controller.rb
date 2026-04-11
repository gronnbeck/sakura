# frozen_string_literal: true

class WineClubsController < ApplicationController
  allow_unauthenticated_access only: %i[invite]
  before_action :require_system_admin, only: %i[new create]
  before_action :set_wine_club, only: %i[show edit update destroy]
  before_action :require_membership, only: %i[show]
  before_action :require_admin, only: %i[edit update destroy]

  def index
    wine_clubs = Current.user.wine_clubs.merge(Membership.accepted)
    render Views::WineClubs::Index.new(wine_clubs:)
  end

  def show
    memberships = @wine_club.memberships.includes(:user).order(:created_at)
    is_admin = @wine_club.admin?(Current.user)
    render Views::WineClubs::Show.new(wine_club: @wine_club, memberships:, is_admin:)
  end

  def new
    render Views::WineClubs::New.new(wine_club: WineClub.new)
  end

  def create
    wine_club = WineClub.new(wine_club_params)

    if wine_club.save
      wine_club.memberships.create!(user: Current.user, role: "admin", status: "accepted")
      redirect_to wine_club, notice: "Wine club created."
    else
      render Views::WineClubs::New.new(wine_club:), status: :unprocessable_entity
    end
  end

  def edit
    render Views::WineClubs::Edit.new(wine_club: @wine_club)
  end

  def update
    if @wine_club.update(wine_club_params)
      redirect_to @wine_club, notice: "Wine club updated."
    else
      render Views::WineClubs::Edit.new(wine_club: @wine_club), status: :unprocessable_entity
    end
  end

  def invite
    wine_club = WineClub.find_by!(invite_code: params[:invite_code])
    render Views::WineClubs::Invite.new(wine_club:)
  end

  def destroy
    @wine_club.destroy
    redirect_to wine_clubs_path, notice: "Wine club deleted."
  end

  private

  def require_system_admin
    redirect_to wine_clubs_path, alert: "Access denied." unless Current.user.admin?
  end

  def set_wine_club
    @wine_club = WineClub.find(params[:id])
  end

  def require_membership
    redirect_to wine_clubs_path, alert: "Access denied." unless @wine_club.member?(Current.user)
  end

  def require_admin
    redirect_to wine_clubs_path, alert: "Access denied." unless @wine_club.admin?(Current.user)
  end

  def wine_club_params
    params.expect(wine_club: [ :name ])
  end
end
