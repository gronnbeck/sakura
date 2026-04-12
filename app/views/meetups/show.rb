# frozen_string_literal: true

class Views::Meetups::Show < Views::Base
  include Phlex::Rails::Helpers::ButtonTo

  AVATAR_COLORS = %w[#c4b5fd #fca5a5 #86efac #fcd34d #7dd3fc #f9a8d4].freeze

  def initialize(wine_club:, meetup:, attendance:, going:, can_edit:)
    @wine_club = wine_club
    @meetup = meetup
    @attendance = attendance
    @going = going
    @can_edit = can_edit
  end

  def view_template
    div(class: "page-header") do
      h1 { @wine_club.name }
    end

    render Components::WineClubLayout.new(wine_club: @wine_club, active: :meet) do
      a(href: wine_club_meetups_path(@wine_club), class: "link-subtle") { "Back to meetups" }

      div(class: "page-header", style: "margin-top: 1rem") do
        h2(style: "margin: 0") { @meetup.title }
        if @can_edit
          a(href: edit_wine_club_meetup_path(@wine_club, @meetup), class: "link-subtle") { "Edit" }
        end
      end

      div(class: "meetup-detail") do
        div(class: "meetup-meta") do
          span { @meetup.starts_at.strftime("%b %-d, %Y at %-I:%M %p") }
          span { @meetup.location } if @meetup.location.present?
        end

        if @meetup.description.present?
          p(class: "meetup-description") { @meetup.description }
        end

        div(class: "host-list") do
          span(class: "host-label") { @meetup.hosts.size == 1 ? "Hosted by" : "Hosts" }
          @meetup.hosts.each do |host|
            div(class: "host-chip") do
              avatar(host)
              span { host.name || host.email_address }
            end
          end
        end
      end

      # RSVP section
      div(class: "rsvp-section") do
        if @meetup.past?
          div(class: "rsvp-status") { "This meetup has passed" }
        elsif @attendance&.status == "going"
          div(class: "rsvp-status rsvp-going") do
            span { "You're going" }
          end
          button_to "Can't make it",
            wine_club_meetup_attendance_path(@wine_club, @meetup),
            method: :delete,
            class: "btn btn-small"
        elsif @attendance&.status == "not_going"
          div(class: "rsvp-status rsvp-not-going") do
            span { "You're not going" }
          end
          button_to "I'll be there",
            wine_club_meetup_attendance_path(@wine_club, @meetup),
            params: { status: "going" },
            class: "btn btn-primary btn-small"
        else
          div(class: "rsvp-buttons") do
            button_to "I'll be there",
              wine_club_meetup_attendance_path(@wine_club, @meetup),
              params: { status: "going" },
              class: "btn btn-primary btn-small"
            button_to "Can't make it",
              wine_club_meetup_attendance_path(@wine_club, @meetup),
              params: { status: "not_going" },
              class: "btn btn-small"
          end
        end
      end

      # Attendees
      if @going.any?
        h2 { "Going (#{@going.size})" }
        div(class: "attendee-list") do
          @going.each do |attendance|
            div(class: "attendee-row") do
              avatar(attendance.user)
              span(class: "member-email") { attendance.user.email_address }
            end
          end
        end
      end
    end
  end

  private

  def avatar(user)
    initial = user.email_address[0].upcase
    color = AVATAR_COLORS[user.id % AVATAR_COLORS.length]
    span(class: "avatar", style: "background: #{color}") { initial }
  end
end
