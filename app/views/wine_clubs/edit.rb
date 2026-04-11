# frozen_string_literal: true

class Views::WineClubs::Edit < Views::Base
  def initialize(wine_club:)
    @wine_club = wine_club
  end

  def view_template
    h1 { "Edit Wine Club" }

    render Views::WineClubs::Form.new(wine_club: @wine_club, url: wine_club_path(@wine_club), method: :patch)
  end
end
