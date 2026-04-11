# frozen_string_literal: true

class Views::WineClubs::Invite < Views::Base
  def initialize(wine_club:)
    @wine_club = wine_club
  end

  def view_template
    div(class: "invite-page") do
      h1 { "You're invited to #{@wine_club.name}" }
      p(class: "invite-subtitle") { "Join this wine club to participate in tastings and events." }
      a(href: new_join_path(invite_code: @wine_club.invite_code), class: "btn btn-primary") { "Join this club" }
    end
  end
end
