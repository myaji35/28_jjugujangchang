class Subscription < ApplicationRecord
  belongs_to :user
  belongs_to :product

  # Validations
  validates :interval, presence: true, inclusion: { in: [1, 2, 4] }
  validates :next_billing_date, presence: true

  # Scopes
  scope :active, -> { where(active: true) }
  scope :due_for_billing, -> { active.where("next_billing_date <= ?", Date.today) }

  # Callbacks
  after_create :set_initial_billing_date

  # Instance methods
  def update_next_billing_date!
    update!(next_billing_date: next_billing_date + interval.weeks)
  end

  private

  def set_initial_billing_date
    update_column(:next_billing_date, interval.weeks.from_now.to_date) if next_billing_date.blank?
  end
end
