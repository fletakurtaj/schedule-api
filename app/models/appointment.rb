class Appointment < ApplicationRecord
  STATUSES = %w[pending confirmed cancelled].freeze

  validates :title, :starts_at, :ends_at, :status, :client_name, :client_email, presence: true
  validates :status, inclusion: { in: STATUSES }
  validate :ends_after_starts

  private

  def ends_after_starts
    return if starts_at.blank? || ends_at.blank?

    if ends_at <= starts_at
      errors.add(:ends_at, "must be after starts_at")
    end
  end
end
