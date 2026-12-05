class Subject < ApplicationRecord
  has_many :assignments, dependent: :restrict_with_error
  has_many :study_sessions, dependent: :restrict_with_error
  normalizes :name, with: ->(value) { value.strip }
  validates :name, presence: true, length: { maximum: 100 }, uniqueness: true
end
