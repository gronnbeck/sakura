class Meetup < ApplicationRecord
  belongs_to :wine_club
  belongs_to :creator, class_name: "User"

  has_many :attendances, dependent: :destroy
  has_many :attendees, through: :attendances, source: :user

  validates :title, presence: true
  validates :starts_at, presence: true

  scope :upcoming, -> { where(starts_at: Time.current..).order(starts_at: :asc) }
  scope :past, -> { where(starts_at: ...Time.current).order(starts_at: :desc) }
end
