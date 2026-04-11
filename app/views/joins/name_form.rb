# frozen_string_literal: true

class Views::Joins::NameForm < Views::Base
  include Phlex::Rails::Helpers::FormWith

  def initialize(wine_club:, email:)
    @wine_club = wine_club
    @email = email
  end

  def view_template
    h1 { "Join #{@wine_club.name}" }
    p(class: "auth-subtitle") { "One more step — tell us your name." }

    form_with(url: join_path(invite_code: @wine_club.invite_code), class: "form") do |f|
      f.hidden_field :email_address, value: @email

      div(class: "form-group") do
        f.label :name, "Name"
        f.text_field :name, autofocus: true, required: true, placeholder: "Your name"
      end

      div(class: "form-actions") do
        f.submit "Join", class: "btn btn-primary"
      end
    end
  end
end
