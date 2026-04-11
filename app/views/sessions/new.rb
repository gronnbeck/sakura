# frozen_string_literal: true

class Views::Sessions::New < Views::Base
  include Phlex::Rails::Helpers::FormWith

  def view_template
    h1 { "Sign in" }

    p(class: "auth-subtitle") { "Enter your email and we'll send you a magic link." }

    form_with(url: session_path, class: "form") do |f|
      div(class: "form-group") do
        f.label :email_address, "Email"
        f.email_field :email_address, autofocus: true, required: true, placeholder: "you@example.com"
      end

      div(class: "form-actions") do
        f.submit "Send magic link", class: "btn btn-primary"
      end
    end
  end
end
