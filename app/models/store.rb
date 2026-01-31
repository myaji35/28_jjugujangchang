class Store < ApplicationRecord
  # Active Storage
  has_many_attached :images

  # Associations
  has_many :reservations, dependent: :destroy

  # Validations
  validates :name, presence: true
  validates :address, presence: true
  validates :latitude, numericality: { greater_than_or_equal_to: -90, less_than_or_equal_to: 90 }, allow_nil: true
  validates :longitude, numericality: { greater_than_or_equal_to: -180, less_than_or_equal_to: 180 }, allow_nil: true
  validates :rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }, allow_nil: true

  # Scopes
  scope :reservation_available, -> { where(reservation_available: true) }
  scope :near, ->(lat, lng, distance_km = 5) {
    where("latitude BETWEEN ? AND ? AND longitude BETWEEN ? AND ?",
          lat - (distance_km / 111.0),
          lat + (distance_km / 111.0),
          lng - (distance_km / (111.0 * Math.cos(lat * Math::PI / 180))),
          lng + (distance_km / (111.0 * Math.cos(lat * Math::PI / 180))))
  }

  # Instance methods
  def average_rating
    rating || 0.0
  end
end
