# frozen_string_literal: true

class TastingNotesController < ApplicationController
  before_action :set_wine_club
  before_action :set_meetup
  before_action :set_meetup_wine
  before_action :require_membership

  def show
    note = @meetup_wine.tasting_notes.find_or_initialize_by(user: Current.user)
    wine_number = @meetup.meetup_wines.order(:id).pluck(:id).index(@meetup_wine.id).to_i + 1
    mine = @meetup_wine.user == Current.user
    render Views::TastingNotes::Show.new(
      wine_club: @wine_club, meetup: @meetup, meetup_wine: @meetup_wine,
      note:, wine_number:, mine:
    )
  end

  def create
    note = @meetup_wine.tasting_notes.find_or_initialize_by(user: Current.user)
    note.assign_attributes(note_params)

    if note.save
      redirect_to taste_wine_club_meetup_path(@wine_club, @meetup), notice: "Note saved."
    else
      wine_number = @meetup.meetup_wines.order(:id).pluck(:id).index(@meetup_wine.id).to_i + 1
      mine = @meetup_wine.user == Current.user
      render Views::TastingNotes::Show.new(
        wine_club: @wine_club, meetup: @meetup, meetup_wine: @meetup_wine,
        note:, wine_number:, mine:
      ), status: :unprocessable_entity
    end
  end

  def update
    note = @meetup_wine.tasting_notes.find_by!(user: Current.user)
    if note.update(note_params)
      redirect_to taste_wine_club_meetup_path(@wine_club, @meetup), notice: "Note updated."
    else
      wine_number = @meetup.meetup_wines.order(:id).pluck(:id).index(@meetup_wine.id).to_i + 1
      mine = @meetup_wine.user == Current.user
      render Views::TastingNotes::Show.new(
        wine_club: @wine_club, meetup: @meetup, meetup_wine: @meetup_wine,
        note:, wine_number:, mine:
      ), status: :unprocessable_entity
    end
  end

  private

  def set_wine_club
    @wine_club = WineClub.find(params[:wine_club_id])
  end

  def set_meetup
    @meetup = @wine_club.meetups.find(params[:meetup_id])
  end

  def set_meetup_wine
    @meetup_wine = @meetup.meetup_wines.find(params[:id])
  end

  def require_membership
    redirect_to wine_clubs_path, alert: "Access denied." unless @wine_club.member?(Current.user)
  end

  def note_params
    params.expect(tasting_note: [ :body, :score ])
  end
end
