# frozen_string_literal: true

class Views::Joins::New < Views::Base
  include Phlex::Rails::Helpers::FormWith

  def initialize(wine_club:)
    @wine_club = wine_club
  end

  def view_template
    h1 { "Join #{@wine_club.name}" }

    form_with(url: join_path(invite_code: @wine_club.invite_code), class: "form") do |f|
      div(class: "form-group") do
        f.label :email_address, "Email"
        f.email_field :email_address, autofocus: true, required: true, placeholder: "you@example.com"
      end

      div(class: "form-actions") do
        f.submit "Join", class: "btn btn-primary"
      end
    end
  end
end
