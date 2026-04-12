# frozen_string_literal: true

class Views::Meetups::New < Views::Base
  def initialize(wine_club:, meetup:)
    @wine_club = wine_club
    @meetup = meetup
  end

  def view_template
    div(class: "page-header") do
      h1 { @wine_club.name }
    end

    render Components::WineClubLayout.new(wine_club: @wine_club, active: :meet) do
      h2 { "New meetup" }
      render Views::Meetups::Form.new(meetup: @meetup, url: wine_club_meetups_path(@wine_club))
    end
  end
end
