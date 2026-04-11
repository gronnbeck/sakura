class User < ApplicationRecord
  has_many :sessions, dependent: :destroy
  has_many :memberships, dependent: :destroy
  has_many :wine_clubs, through: :memberships

  validates :email_address, presence: true, uniqueness: true

  normalizes :email_address, with: ->(email) { email.strip.downcase }

  generates_token_for :magic_link, expires_in: 15.minutes
end
