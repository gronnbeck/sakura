class Wine < ApplicationRecord
  has_many :cellar_entries, dependent: :restrict_with_error

  validates :name, presence: true
end
