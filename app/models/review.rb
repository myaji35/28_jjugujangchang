class Review < ApplicationRecord
  # Active Storage
  has_many_attached :photos

  belongs_to :user
  belongs_to :product

  # Validations
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :content, length: { minimum: 10 }, allow_blank: true

  # Scopes
  scope :verified, -> { where(verified_purchase: true) }
  scope :recent, -> { order(created_at: :desc) }
  scope :by_rating, ->(rating) { where(rating: rating) }

  # Callbacks
  after_create :update_product_rating

  private

  def update_product_rating
    # 제품의 평균 평점을 업데이트하는 로직은 Product 모델에서 처리 가능
  end
end
