# frozen_string_literal: true

class Views::WineClubs::Show < Views::Base
  include Phlex::Rails::Helpers::FormWith
  include Phlex::Rails::Helpers::ButtonTo

  AVATAR_COLORS = %w[#c4b5fd #fca5a5 #86efac #fcd34d #7dd3fc #f9a8d4].freeze

  def initialize(wine_club:, memberships:, is_admin:)
    @wine_club = wine_club
    @memberships = memberships
    @is_admin = is_admin
  end

  def view_template
    div(class: "page-header") do
      h1 { @wine_club.name }
      if @is_admin
        a(href: edit_wine_club_path(@wine_club), class: "link-subtle") { "Edit" }
      end
    end

    render Components::WineClubLayout.new(wine_club: @wine_club, active: :members) do
    h2 { "Members" }
    div(class: "member-list") do
      @memberships.each do |membership|
        div(class: "member-row") do
          div(class: "member-info") do
            avatar(membership.user)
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
      div(class: "invite-link-row", data: { controller: "clipboard" }) do
        code(class: "invite-link-url") { wine_club_invite_url(@wine_club.invite_code) }
        input(type: "hidden", value: wine_club_invite_url(@wine_club.invite_code), data: { clipboard_target: "source" })
        button(
          type: "button",
          class: "btn btn-small btn-copy",
          data: { action: "clipboard#copy", clipboard_target: "button" }
        ) { "Copy link" }
      end

      h2 { "Invite by email" }
      div(class: "input-with-button") do
        form_with(url: wine_club_memberships_path(@wine_club), class: "input-with-button-form") do |f|
          f.email_field :email_address, required: true, placeholder: "Enter email address..."
          f.submit "Send invite", class: "btn btn-primary btn-small"
        end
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
