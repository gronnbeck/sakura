class CellarEntry < ApplicationRecord
  belongs_to :wine_club
  belongs_to :wine
  belongs_to :holder, class_name: "User"

  validates :quantity, presence: true, numericality: { greater_than: 0 }
end
