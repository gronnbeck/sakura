class Membership < ApplicationRecord
  belongs_to :wine_club
  belongs_to :user

  validates :role, inclusion: { in: %w[admin regular] }
  validates :status, inclusion: { in: %w[invited accepted] }
  validates :user_id, uniqueness: { scope: :wine_club_id }

  scope :accepted, -> { where(status: "accepted") }
  scope :invited, -> { where(status: "invited") }
  scope :admins, -> { where(role: "admin") }

  generates_token_for :invitation, expires_in: 7.days

  def accept!
    update!(status: "accepted")
  end

  def invited?
    status == "invited"
  end

  def accepted?
    status == "accepted"
  end

  def admin?
    role == "admin"
  end
end
