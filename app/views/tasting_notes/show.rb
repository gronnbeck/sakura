# frozen_string_literal: true

class Views::TastingNotes::Show < Views::Base
  include Phlex::Rails::Helpers::FormWith

  PREFIXES = %w[Chateau Domaine Clos Maison Cave].freeze
  MIDDLES = %w[
    Beaumont Fontaine Bellevue Montrose Latour Margaux
    Rochelle Valmont Durand Lefevre Petit Blanchard
    Chevalier Montagne Riviere Soleil Aubry Colline
  ].freeze
  SUFFIXES = [ "", " Reserve", " Grand Cru", " Premier Cru", " Superieur", " Vieilles Vignes" ].freeze

  def initialize(wine_club:, meetup:, meetup_wine:, note:, wine_number:, mine:)
    @wine_club = wine_club
    @meetup = meetup
    @meetup_wine = meetup_wine
    @note = note
    @wine_number = wine_number
    @mine = mine
  end

  def view_template
    div(class: "page-header") do
      a(href: taste_wine_club_meetup_path(@wine_club, @meetup), class: "link-subtle") { "Back to tasting" }
    end

    div(class: "taste-wine-header") do
      span(class: "taste-number-lg") { "##{@wine_number}" }
      div do
        h1(style: "margin: 0") { fake_wine_name(@meetup_wine.id) }
        if @mine
          p(class: "taste-real-name") { @meetup_wine.wine.name }
        end
      end
    end

    h2 { "Your tasting note" }

    url = if @note.persisted?
      wine_club_meetup_tasting_note_path(@wine_club, @meetup, @meetup_wine)
    else
      wine_club_meetup_tasting_notes_path(@wine_club, @meetup, id: @meetup_wine.id)
    end

    method = @note.persisted? ? :patch : :post

    form_with(model: @note, url:, method:, class: "form") do |f|
      if @note.errors.any?
        div(class: "form-errors") do
          ul do
            @note.errors.full_messages.each do |message|
              li { message }
            end
          end
        end
      end

      div(class: "form-group") do
        f.label :score, "Score (1-6)"
        div(class: "score-picker") do
          (1..6).each do |n|
            label(class: "score-option#{ ' selected' if @note.score == n}") do
              f.radio_button :score, n, class: "score-radio"
              span(class: "score-label") { n.to_s }
            end
          end
        end
      end

      div(class: "form-group") do
        f.label :body, "Notes"
        f.text_area :body, rows: 4, placeholder: "Aroma, taste, finish..."
      end

      div(class: "form-actions") do
        f.submit(@note.persisted? ? "Update note" : "Save note", class: "btn btn-primary")
      end
    end
  end

  private

  def fake_wine_name(seed)
    rng = Random.new(seed)
    prefix = PREFIXES[rng.rand(PREFIXES.size)]
    middle = MIDDLES[rng.rand(MIDDLES.size)]
    suffix = SUFFIXES[rng.rand(SUFFIXES.size)]
    "#{prefix} #{middle}#{suffix}"
  end
end
