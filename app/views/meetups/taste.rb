# frozen_string_literal: true

class Views::Meetups::Taste < Views::Base
  AVATAR_COLORS = %w[#c4b5fd #fca5a5 #86efac #fcd34d #7dd3fc #f9a8d4].freeze

  PREFIXES = %w[Chateau Domaine Clos Maison Cave].freeze
  MIDDLES = %w[
    Beaumont Fontaine Bellevue Montrose Latour Margaux
    Rochelle Valmont Durand Lefevre Petit Blanchard
    Chevalier Montagne Riviere Soleil Aubry Colline
  ].freeze
  SUFFIXES = [ "", " Reserve", " Grand Cru", " Premier Cru", " Superieur", " Vieilles Vignes" ].freeze

  def initialize(wine_club:, meetup:, wines:)
    @wine_club = wine_club
    @meetup = meetup
    @wines = wines
  end

  def view_template
    div(class: "page-header") do
      h1 { @meetup.title }
      a(href: wine_club_meetup_path(@wine_club, @meetup), class: "link-subtle") { "Exit tasting" }
    end

    p(class: "wines-hint") { "#{@wines.size} wines to taste. Your wines show the real name below." }

    div(class: "taste-list") do
      @wines.each_with_index do |mw, i|
        mine = mw.user == Current.user
        div(class: "taste-card#{' taste-card-mine' if mine}") do
          div(class: "taste-number") { "##{i + 1}" }
          div(class: "taste-info") do
            p(class: "taste-anon-name") { fake_wine_name(mw.id) }
            if mine
              p(class: "taste-real-name") { mw.wine.name }
            end
          end
        end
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
