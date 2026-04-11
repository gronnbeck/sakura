# frozen_string_literal: true

class Views::Joins::Confirmation < Views::Base
  def initialize(wine_club:)
    @wine_club = wine_club
  end

  def view_template
    div(class: "confirmation") do
      h1 { "You're in!" }
      p { "You've joined #{@wine_club.name}." }
      a(href: new_session_path, class: "btn btn-primary") { "Sign in to get started" }
    end
  end
end
