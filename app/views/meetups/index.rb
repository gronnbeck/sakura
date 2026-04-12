# frozen_string_literal: true

class Views::Meetups::Index < Views::Base
  def initialize(wine_club:, meetups:, filter:)
    @wine_club = wine_club
    @meetups = meetups
    @filter = filter
  end

  def view_template
    div(class: "page-header") do
      h1 { @wine_club.name }
    end

    render Components::WineClubLayout.new(wine_club: @wine_club, active: :meet) do
      div(class: "page-header") do
        h2(style: "margin: 0") { "Meetups" }
        a(href: new_wine_club_meetup_path(@wine_club), class: "btn btn-primary btn-small") { "New meetup" }
      end

      div(class: "filter-tabs") do
        filter_tab("Upcoming", wine_club_meetups_path(@wine_club), @filter == :upcoming)
        filter_tab("Past", wine_club_meetups_path(@wine_club, filter: "past"), @filter == :past)
      end

      if @meetups.any?
        div(class: "meetup-list") do
          @meetups.each do |meetup|
            a(href: wine_club_meetup_path(@wine_club, meetup), class: "meetup-card") do
              p(class: "meetup-title") { meetup.title }
              div(class: "meetup-meta") do
                span { meetup.starts_at.strftime("%b %-d, %Y at %-I:%M %p") }
                span { meetup.location } if meetup.location.present?
              end
              if meetup.description.present?
                p(class: "meetup-description") { meetup.description }
              end
            end
          end
        end
      else
        div(class: "empty-state") do
          p { @filter == :past ? "No past meetups." : "No upcoming meetups yet." }
        end
      end
    end
  end

  private

  def filter_tab(label, href, active)
    css = "filter-tab"
    css += " active" if active
    a(href:, class: css) { label }
  end
end
