class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :store

  # Validations
  validates :reserved_at, presence: true
  validates :party_size, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 20 }
  validate :reserved_at_cannot_be_in_the_past

  # Enums
  enum :status, {
    pending: 0,
    confirmed: 1,
    cancelled: 2,
    completed: 3
  }, default: :pending

  # Scopes
  scope :upcoming, -> { where("reserved_at > ?", Time.current).where.not(status: [:cancelled, :completed]) }
  scope :past, -> { where("reserved_at <= ?", Time.current) }

  # Instance methods
  def confirm!
    update!(status: :confirmed, confirmed_at: Time.current)
  end

  def cancel!
    update!(status: :cancelled, cancelled_at: Time.current)
  end

  private

  def reserved_at_cannot_be_in_the_past
    if reserved_at.present? && reserved_at < Time.current
      errors.add(:reserved_at, "can't be in the past")
    end
  end
end
