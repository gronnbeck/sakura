class TastingNote < ApplicationRecord
  belongs_to :meetup_wine
  belongs_to :user

  validates :score, presence: true, inclusion: { in: 1..6 }
  validates :user_id, uniqueness: { scope: :meetup_wine_id }
end
