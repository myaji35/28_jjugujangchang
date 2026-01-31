class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy

  # Validations
  validates :total_price, presence: true, numericality: { greater_than: 0 }

  # Enums
  enum :status, {
    pending: 0,
    paid: 1,
    shipped: 2,
    delivered: 3,
    cancelled: 4
  }, default: :pending

  # Scopes
  scope :recent, -> { order(created_at: :desc) }

  # Callbacks
  before_save :calculate_total_price, if: -> { order_items.any? }

  private

  def calculate_total_price
    self.total_price = order_items.sum { |item| item.quantity * item.unit_price }
  end
end
