# frozen_string_literal: true

class Views::WineClubs::Form < Views::Base
  include Phlex::Rails::Helpers::FormWith

  def initialize(wine_club:, url:, method: :post)
    @wine_club = wine_club
    @url = url
    @method = method
  end

  def view_template
    form_with(model: @wine_club, url: @url, method: @method, class: "form") do |f|
      if @wine_club.errors.any?
        div(class: "form-errors") do
          ul do
            @wine_club.errors.full_messages.each do |message|
              li { message }
            end
          end
        end
      end

      div(class: "form-group") do
        f.label :name, "Club name"
        f.text_field :name, required: true, autofocus: true, placeholder: "e.g. Friday Night Sippers"
      end

      div(class: "form-actions") do
        f.submit(@wine_club.persisted? ? "Update wine club" : "Create wine club", class: "btn btn-primary")
      end
    end
  end
end
