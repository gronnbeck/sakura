# frozen_string_literal: true

class Views::CellarEntries::Index < Views::Base
  include Phlex::Rails::Helpers::ButtonTo

  AVATAR_COLORS = %w[#c4b5fd #fca5a5 #86efac #fcd34d #7dd3fc #f9a8d4].freeze

  def initialize(wine_club:, entries:)
    @wine_club = wine_club
    @entries = entries
  end

  def view_template
    div(class: "page-header") do
      h1 { @wine_club.name }
    end

    render Components::WineClubLayout.new(wine_club: @wine_club, active: :cellar) do
      div(class: "page-header") do
        h2(style: "margin: 0") { "Cellar" }
        a(href: new_wine_club_cellar_entry_path(@wine_club), class: "btn btn-primary btn-small") { "Add wine" }
      end

      if @entries.any?
        div(class: "cellar-list") do
          @entries.each do |entry|
            div(class: "cellar-card") do
              div(class: "cellar-card-main") do
                p(class: "cellar-wine-name") { entry.wine.name }
                div(class: "meetup-meta") do
                  span { "#{entry.quantity} bottle#{'s' if entry.quantity != 1}" }
                  if entry.wine.vintage.present?
                    span { entry.wine.vintage.to_s }
                  end
                  if entry.wine.grape.present?
                    span { entry.wine.grape }
                  end
                  if entry.wine.region.present?
                    span { entry.wine.region }
                  end
                end
                div(class: "cellar-holder") do
                  avatar(entry.holder)
                  span(class: "cellar-holder-name") { entry.holder.name || entry.holder.email_address }
                end
              end

              button_to "Remove",
                wine_club_cellar_entry_path(@wine_club, entry),
                method: :delete,
                class: "btn btn-small btn-danger",
                data: { turbo_confirm: "Remove from cellar?" }
            end
          end
        end
      else
        div(class: "empty-state") do
          p { "The cellar is empty." }
          a(href: new_wine_club_cellar_entry_path(@wine_club), class: "btn btn-primary") { "Add the first bottle" }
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
