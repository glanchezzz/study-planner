class Assignment < ApplicationRecord
  belongs_to :subject
  normalizes :title, with: ->(value) { value.strip }
  validates :title, presence: true, length: { maximum: 180 }
  validates :due_on, presence: true
  validates :notes, length: { maximum: 10_000 }
  scope :pending, -> { where(completed_at: nil) }
  scope :overdue, -> { pending.where("due_on < ?", Date.current) }
  scope :due_this_week, -> { pending.where(due_on: Date.current..Date.current.end_of_week) }
end
