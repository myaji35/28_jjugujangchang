class User < ApplicationRecord
  has_secure_password

  # Associations
  has_many :orders, dependent: :destroy
  has_many :subscriptions, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :reservations, dependent: :destroy

  # Validations
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true
  validates :password, length: { minimum: 6 }, if: -> { password.present? }

  # Enums
  enum :status, { active: 0, inactive: 1, suspended: 2 }, default: :active

  # Callbacks
  before_save :downcase_email

  private

  def downcase_email
    self.email = email.downcase if email.present?
  end
end
