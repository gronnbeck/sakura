# frozen_string_literal: true

class Components::WineClubLayout < Components::Base
  def initialize(wine_club:, active:)
    @wine_club = wine_club
    @active = active
  end

  def view_template(&block)
    div(class: "wine-club-layout") do
      # Mobile: hamburger toggle via <details>
      details(class: "wine-club-nav-toggle") do
        summary(class: "hamburger-btn") do
          span(class: "hamburger-icon")
        end
        nav(class: "wine-club-nav wine-club-nav-mobile") do
          nav_link("Members", wine_club_path(@wine_club), :members)
          nav_link("Meet", wine_club_meetups_path(@wine_club), :meet)
        end
      end

      # Desktop: always-visible pinned sidebar
      nav(class: "wine-club-nav wine-club-nav-desktop") do
        nav_link("Members", wine_club_path(@wine_club), :members)
        nav_link("Meet", wine_club_meetups_path(@wine_club), :meet)
      end

      div(class: "wine-club-content", &block)
    end
  end

  private

  def nav_link(label, href, key)
    css = "wine-club-nav-link"
    css += " active" if @active == key
    a(href:, class: css) { label }
  end
end
