# frozen_string_literal: true

class MeetupPolicy < ApplicationPolicy
  def show?
    member?
  end

  def create?
    member?
  end

  def update?
    record.hosts.include?(user) || record.wine_club.admin?(user)
  end

  private

  def member?
    record.wine_club.member?(user)
  end
end
