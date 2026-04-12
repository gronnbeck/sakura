class Attendance < ApplicationRecord
  belongs_to :meetup
  belongs_to :user

  validates :status, inclusion: { in: %w[going not_going] }
  validates :user_id, uniqueness: { scope: :meetup_id }

  scope :going, -> { where(status: "going") }
end
