# frozen_string_literal: true

class Views::Meetups::Show < Views::Base
  include Phlex::Rails::Helpers::ButtonTo
  include Phlex::Rails::Helpers::FormWith

  AVATAR_COLORS = %w[#c4b5fd #fca5a5 #86efac #fcd34d #7dd3fc #f9a8d4].freeze

  PREFIXES = %w[Chateau Domaine Clos Maison Cave].freeze
  MIDDLES = %w[
    Beaumont Fontaine Bellevue Montrose Latour Margaux
    Rochelle Valmont Durand Lefevre Petit Blanchard
    Chevalier Montagne Riviere Soleil Aubry Colline
  ].freeze
  SUFFIXES = [ "", " Reserve", " Grand Cru", " Premier Cru", " Superieur", " Vieilles Vignes" ].freeze

  def initialize(wine_club:, meetup:, attendance:, going:, can_edit:, all_wines:)
    @wine_club = wine_club
    @meetup = meetup
    @attendance = attendance
    @going = going
    @can_edit = can_edit
    @all_wines = all_wines
  end

  def view_template
    div(class: "page-header") do
      h1 { @wine_club.name }
    end

    render Components::WineClubLayout.new(wine_club: @wine_club, active: :meet) do
      div(class: "page-header") do
        h2(style: "margin: 0") { @meetup.title }
        if @can_edit
          a(href: edit_wine_club_meetup_path(@wine_club, @meetup), class: "link-subtle") { "Edit" }
        end
      end

      render_detail
      render_rsvp

      if @all_wines.any?
        div(class: "taste-mode-cta") do
          a(href: taste_wine_club_meetup_path(@wine_club, @meetup), class: "btn btn-primary") { "Start tasting" }
        end
      end

      render_wines
      render_attendees
    end
  end

  private

  def render_detail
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
  end

  def render_rsvp
    div(class: "rsvp-section") do
      if @meetup.past?
        div(class: "rsvp-status") { "This meetup has passed" }
      elsif @attendance&.status == "going"
        div(class: "rsvp-status rsvp-going") { "You're going" }
        button_to "Can't make it",
          wine_club_meetup_attendance_path(@wine_club, @meetup),
          method: :delete, class: "btn btn-small"
      elsif @attendance&.status == "not_going"
        div(class: "rsvp-status rsvp-not-going") { "You're not going" }
        button_to "I'll be there",
          wine_club_meetup_attendance_path(@wine_club, @meetup),
          params: { status: "going" }, class: "btn btn-primary btn-small"
      else
        div(class: "rsvp-buttons") do
          button_to "I'll be there",
            wine_club_meetup_attendance_path(@wine_club, @meetup),
            params: { status: "going" }, class: "btn btn-primary btn-small"
          button_to "Can't make it",
            wine_club_meetup_attendance_path(@wine_club, @meetup),
            params: { status: "not_going" }, class: "btn btn-small"
        end
      end
    end
  end

  def render_wines
    grouped = @all_wines.group_by(&:user)
    total = @all_wines.size

    div(class: "page-header") do
      h2(style: "margin: 0") { "Wines (#{total})" }
      unless @meetup.past?
        details(class: "add-wine-popdown", data: { controller: "popdown" }) do
          summary(class: "btn btn-primary btn-small") { "+ Add" }
          div(class: "add-wine-form") do
            form_with(url: wine_club_meetup_meetup_wines_path(@wine_club, @meetup), class: "form") do |f|
              div(class: "form-group") do
                f.label :wine_name, "Wine name"
                f.text_field :wine_name, required: true, autofocus: true, placeholder: "e.g. Chateau Margaux 2018"
              end
              div(class: "form-actions popdown-actions") do
                f.submit "Add wine", class: "btn btn-primary btn-small"
                button(type: "button", class: "btn btn-small",
                  data: { action: "popdown#close" }) { "Cancel" }
              end
            end
          end
        end
      end
    end
    p(class: "wines-hint") { "You can see your own wines. Other members' wines are hidden until the tasting." }

    if grouped.any?
      grouped.each do |user, wines|
        mine = user == Current.user
        div(class: "wine-group") do
          div(class: "wine-group-header") do
            avatar(user)
            span(class: "member-email") { user.name || user.email_address }
            if mine
              span(class: "badge badge-admin") { "you" }
            end
            span(class: "badge badge-regular") { "#{wines.size} wine#{'s' if wines.size != 1}" }
          end

          div(class: "wine-group-list") do
            wines.each do |mw|
              if mine
                div(class: "wine-group-row") do
                  div do
                    span(class: "my-wine-name") { mw.wine.name }
                    if mw.wine.vintage.present?
                      span(class: "meetup-meta") { " #{mw.wine.vintage}" }
                    end
                  end
                  unless @meetup.past?
                    button_to "Remove",
                      wine_club_meetup_meetup_wine_path(@wine_club, @meetup, mw),
                      method: :delete, class: "btn btn-small btn-danger"
                  end
                end
              else
                div(class: "wine-group-row") do
                  span(class: "fake-wine-chip") { fake_wine_name(mw.id) }
                end
              end
            end
          end
        end
      end
    else
      p(class: "meetup-description") { "No wines added yet." }
    end

    # form is now in the popdown above
  end

  def render_attendees
    return unless @going.any?

    h2 { "Going (#{@going.size})" }
    div(class: "attendee-list") do
      @going.each do |attendance|
        div(class: "attendee-row") do
          div(class: "attendee-info") do
            avatar(attendance.user)
            span(class: "member-email") { attendance.user.email_address }
          end
        end
      end
    end
  end

  def fake_wine_name(seed)
    rng = Random.new(seed)
    prefix = PREFIXES[rng.rand(PREFIXES.size)]
    middle = MIDDLES[rng.rand(MIDDLES.size)]
    suffix = SUFFIXES[rng.rand(SUFFIXES.size)]
    "#{prefix} #{middle}#{suffix}"
  end

  def avatar(user)
    initial = user.email_address[0].upcase
    color = AVATAR_COLORS[user.id % AVATAR_COLORS.length]
    span(class: "avatar", style: "background: #{color}") { initial }
  end
end
