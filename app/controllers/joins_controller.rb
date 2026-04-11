# frozen_string_literal: true

class JoinsController < ApplicationController
  allow_unauthenticated_access

  before_action :set_wine_club

  def new
    render Views::Joins::New.new(wine_club: @wine_club)
  end

  def create
    email = params[:email_address]&.strip&.downcase
    user = User.find_by(email_address: email)

    if user.nil? && params[:name].blank?
      render Views::Joins::NameForm.new(wine_club: @wine_club, email:)
      return
    end

    user ||= User.create!(email_address: email, name: params[:name])
    membership = @wine_club.memberships.find_or_initialize_by(user:)

    if membership.new_record?
      membership.update!(role: "regular", status: "accepted")
    elsif membership.invited?
      membership.accept!
    end

    render Views::Joins::Confirmation.new(wine_club: @wine_club)
  end

  private

  def set_wine_club
    @wine_club = WineClub.find_by!(invite_code: params[:invite_code])
  end
end
