class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  # Validations
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :unit_price, presence: true, numericality: { greater_than: 0 }

  # Callbacks
  before_validation :set_unit_price, if: -> { unit_price.blank? && product.present? }

  # Instance methods
  def total_price
    quantity * unit_price
  end

  private

  def set_unit_price
    self.unit_price = product.price
  end
end
