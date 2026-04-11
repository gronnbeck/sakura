# frozen_string_literal: true

class Views::WineClubs::Index < Views::Base
  def initialize(wine_clubs:)
    @wine_clubs = wine_clubs
  end

  def view_template
    div(class: "page-header") do
      h1 { "My Wine Clubs" }
      if Current.user.admin?
        a(href: new_wine_club_path, class: "btn btn-primary") { "New Wine Club" }
      end
    end

    if @wine_clubs.any?
      div(class: "card-list") do
        @wine_clubs.each do |wine_club|
          a(href: wine_club_path(wine_club), class: "card card-link") do
            h2(class: "card-title") { wine_club.name }
            p(class: "card-meta") do
              count = wine_club.accepted_memberships.count
              plain "#{count} #{count == 1 ? 'member' : 'members'}"
            end
          end
        end
      end
    else
      div(class: "empty-state") do
        p { "You're not in any wine clubs yet." }
        if Current.user.admin?
          a(href: new_wine_club_path, class: "btn btn-primary") { "Create your first wine club" }
        end
      end
    end
  end
end
