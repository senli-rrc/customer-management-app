class Customer < ApplicationRecord
  has_one_attached :image

  # validates :full_name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :phone_number, format: { with: /\A[\d\s\-\(\)\+\.]+\z/, message: "must be a valid phone number" }, allow_blank: true
  validates :email_address, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :notes, length: { maximum: 1000 }

  # Define searchable attributes for Ransack (used by ActiveAdmin)
  def self.ransackable_attributes(auth_object = nil)
    ["created_at", "email_address", "full_name", "id", "notes", "phone_number", "province", "updated_at"]
  end
end
