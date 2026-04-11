# frozen_string_literal: true

class Views::WineClubs::New < Views::Base
  def initialize(wine_club:)
    @wine_club = wine_club
  end

  def view_template
    h1 { "New Wine Club" }

    render Views::WineClubs::Form.new(wine_club: @wine_club, url: wine_clubs_path)
  end
end
