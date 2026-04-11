# frozen_string_literal: true

class Views::Sessions::Create < Views::Base
  def view_template
    div(class: "auth-confirmation") do
      h1 { "Check your inbox" }
      p { "We sent a magic link to your email. Click it to sign in." }
      p(class: "auth-subtitle") { "The link expires in 15 minutes." }
    end
  end
end
