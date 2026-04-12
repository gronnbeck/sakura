# frozen_string_literal: true

class CellarEntriesController < ApplicationController
  before_action :set_wine_club
  before_action :require_membership

  def index
    entries = @wine_club.cellar_entries.includes(:wine, :holder).order("wines.name")
    render Views::CellarEntries::Index.new(wine_club: @wine_club, entries:)
  end

  def new
    render Views::CellarEntries::New.new(wine_club: @wine_club, cellar_entry: CellarEntry.new, wine: Wine.new)
  end

  def create
    wine = Wine.find_or_initialize_by(name: params[:wine_name]&.strip)
    wine.assign_attributes(
      region: params[:wine_region]&.strip.presence,
      grape: params[:wine_grape]&.strip.presence,
      vintage: params[:wine_vintage].presence
    )
    wine.save!

    entry = @wine_club.cellar_entries.build(
      wine: wine,
      holder: User.find(params[:holder_id]),
      quantity: params[:quantity]
    )

    if entry.save
      redirect_to wine_club_cellar_entries_path(@wine_club), notice: "Added to cellar."
    else
      render Views::CellarEntries::New.new(wine_club: @wine_club, cellar_entry: entry, wine: wine),
             status: :unprocessable_entity
    end
  end

  def destroy
    entry = @wine_club.cellar_entries.find(params[:id])
    entry.destroy
    redirect_to wine_club_cellar_entries_path(@wine_club), notice: "Removed from cellar."
  end

  private

  def set_wine_club
    @wine_club = WineClub.find(params[:wine_club_id])
  end

  def require_membership
    redirect_to wine_clubs_path, alert: "Access denied." unless @wine_club.member?(Current.user)
  end
end
