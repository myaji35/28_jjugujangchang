class Product < ApplicationRecord
  # Active Storage
  has_many_attached :images

  # Associations
  has_many :order_items, dependent: :destroy
  has_many :subscriptions, dependent: :destroy
  has_many :reviews, dependent: :destroy

  # Validations
  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :weight, numericality: { greater_than: 0 }, allow_nil: true
  validates :stock_quantity, numericality: { greater_than_or_equal_to: 0 }
  validates :spicy_level, inclusion: { in: %w[mild medium hot], allow_blank: true }

  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? }

  # Scopes
  scope :available, -> { where(available: true) }
  scope :in_stock, -> { where("stock_quantity > ?", 0) }

  private

  def generate_slug
    self.slug = name.parameterize if name.present?
  end
end
