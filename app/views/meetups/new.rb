# frozen_string_literal: true

class Views::Meetups::New < Views::Base
  include Phlex::Rails::Helpers::FormWith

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

      form_with(model: @meetup, url: wine_club_meetups_path(@wine_club), class: "form") do |f|
        if @meetup.errors.any?
          div(class: "form-errors") do
            ul do
              @meetup.errors.full_messages.each do |message|
                li { message }
              end
            end
          end
        end

        div(class: "form-group") do
          f.label :title, "Title"
          f.text_field :title, required: true, autofocus: true, placeholder: "e.g. Blind Tasting Night"
        end

        div(class: "form-group") do
          f.label :starts_at, "Date & time"
          f.datetime_local_field :starts_at, required: true
        end

        div(class: "form-group") do
          f.label :location, "Location"
          f.text_field :location, placeholder: "e.g. Ken's place"
        end

        div(class: "form-group") do
          f.label :description, "Description"
          f.text_area :description, rows: 3, placeholder: "Optional notes..."
        end

        div(class: "form-actions") do
          f.submit "Create meetup", class: "btn btn-primary"
        end
      end
    end
  end
end
