# frozen_string_literal: true

class Views::CellarEntries::New < Views::Base
  include Phlex::Rails::Helpers::FormWith

  def initialize(wine_club:, cellar_entry:, wine:)
    @wine_club = wine_club
    @cellar_entry = cellar_entry
    @wine = wine
    @members = wine_club.members
  end

  def view_template
    div(class: "page-header") do
      h1 { @wine_club.name }
    end

    render Components::WineClubLayout.new(wine_club: @wine_club, active: :cellar) do
      h2 { "Add wine to cellar" }

      form_with(url: wine_club_cellar_entries_path(@wine_club), class: "form") do |f|
        if @cellar_entry.errors.any?
          div(class: "form-errors") do
            ul do
              @cellar_entry.errors.full_messages.each do |message|
                li { message }
              end
            end
          end
        end

        div(class: "form-group") do
          f.label :wine_name, "Wine name"
          f.text_field :wine_name, value: @wine.name, required: true, autofocus: true,
            placeholder: "e.g. Chateau Margaux"
        end

        div(class: "form-group") do
          f.label :wine_vintage, "Vintage"
          f.text_field :wine_vintage, value: @wine.vintage, placeholder: "e.g. 2018"
        end

        div(class: "form-group") do
          f.label :wine_grape, "Grape"
          f.text_field :wine_grape, value: @wine.grape, placeholder: "e.g. Cabernet Sauvignon"
        end

        div(class: "form-group") do
          f.label :wine_region, "Region"
          f.text_field :wine_region, value: @wine.region, placeholder: "e.g. Bordeaux"
        end

        div(class: "form-group") do
          f.label :holder_id, "Held by"
          f.select :holder_id, @members.map { |m| [ m.name || m.email_address, m.id ] },
            {}, required: true
        end

        div(class: "form-group") do
          f.label :quantity, "Quantity"
          f.number_field :quantity, value: @cellar_entry.quantity || 1, min: 1, required: true
        end

        div(class: "form-actions") do
          f.submit "Add to cellar", class: "btn btn-primary"
        end
      end
    end
  end
end
