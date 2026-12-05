class StudySession < ApplicationRecord
  belongs_to :subject
  validates :studied_on, presence: true
  validates :minutes, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 720 }
  validates :notes, length: { maximum: 2000 }
  validate :date_is_not_in_the_future
  scope :this_week, -> { where(studied_on: Date.current.beginning_of_week..Date.current.end_of_week) }

  private

  def date_is_not_in_the_future
    errors.add(:studied_on, "cannot be in the future") if studied_on && studied_on > Date.current
  end
end
