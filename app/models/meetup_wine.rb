class MeetupWine < ApplicationRecord
  belongs_to :meetup
  belongs_to :user
  belongs_to :wine

  has_many :tasting_notes, dependent: :destroy

  validates :wine_id, uniqueness: { scope: [ :meetup_id, :user_id ] }
end
