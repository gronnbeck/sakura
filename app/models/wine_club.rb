class WineClub < ApplicationRecord
  has_many :memberships, dependent: :destroy
  has_many :users, through: :memberships

  has_many :accepted_memberships, -> { accepted }, class_name: "Membership"
  has_many :members, through: :accepted_memberships, source: :user

  has_many :meetups, dependent: :destroy
  has_many :cellar_entries, dependent: :destroy
  has_many :wines, through: :cellar_entries

  has_secure_token :invite_code

  validates :name, presence: true

  def admin?(user)
    memberships.exists?(user: user, role: "admin", status: "accepted")
  end

  def member?(user)
    memberships.exists?(user: user, status: "accepted")
  end
end
