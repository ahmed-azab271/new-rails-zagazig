class User < ApplicationRecord
  before_validation :normalize_email

  validates :name, :dob, :email, :phone_number, :address, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :email, uniqueness: { case_sensitive: false }

  private

  def normalize_email
    self.email = email.to_s.downcase.strip
  end
end
