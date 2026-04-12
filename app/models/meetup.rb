class Meetup < ApplicationRecord
  belongs_to :wine_club
  belongs_to :creator, class_name: "User"

  has_many :meetup_hosts, dependent: :destroy
  has_many :hosts, through: :meetup_hosts, source: :user

  has_many :attendances, dependent: :destroy
  has_many :attendees, through: :attendances, source: :user

  has_many :meetup_wines, dependent: :destroy

  validates :title, presence: true
  validates :starts_at, presence: true

  scope :upcoming, -> { where(starts_at: Date.current.beginning_of_day..).order(starts_at: :asc) }
  scope :past, -> { where(starts_at: ...Date.current.beginning_of_day).order(starts_at: :desc) }

  def past?
    starts_at < Date.current.beginning_of_day
  end
end
