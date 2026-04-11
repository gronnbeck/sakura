# frozen_string_literal: true

class Views::WineClubs::Show < Views::Base
  include Phlex::Rails::Helpers::FormWith
  include Phlex::Rails::Helpers::ButtonTo

  def initialize(wine_club:, memberships:, is_admin:)
    @wine_club = wine_club
    @memberships = memberships
    @is_admin = is_admin
  end

  def view_template
    div(class: "page-header") do
      h1 { @wine_club.name }
      if @is_admin
        a(href: edit_wine_club_path(@wine_club), class: "btn btn-small") { "Edit" }
      end
    end

    h2 { "Members" }
    div(class: "member-list") do
      @memberships.each do |membership|
        div(class: "member-row") do
          div(class: "member-info") do
            span(class: "member-email") { membership.user.email_address }
            span(class: "badge badge-#{membership.role}") { membership.role }
            if membership.invited?
              span(class: "badge badge-invited") { "invited" }
            end
          end

          if @is_admin && membership.user != Current.user
            button_to "Remove",
              wine_club_membership_path(@wine_club, membership),
              method: :delete,
              class: "btn btn-small btn-danger",
              data: { turbo_confirm: "Remove #{membership.user.email_address}?" }
          end
        end
      end
    end

    if @is_admin
      h2 { "Invite link" }
      div(class: "invite-link-box") do
        code(class: "invite-link-url") { wine_club_invite_url(@wine_club.invite_code) }
      end

      h2 { "Invite by email" }
      form_with(url: wine_club_memberships_path(@wine_club), class: "form form-inline") do |f|
        div(class: "form-group") do
          f.label :email_address, "Email"
          f.email_field :email_address, required: true, placeholder: "friend@example.com"
        end

        div(class: "form-actions") do
          f.submit "Send invitation", class: "btn btn-primary"
        end
      end
    end
  end
end
