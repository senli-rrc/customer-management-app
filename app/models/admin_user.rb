class AdminUser < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable,
         :recoverable, :rememberable, :validatable

  # Define searchable attributes for Ransack (used by ActiveAdmin)
  # Excluding sensitive attributes like encrypted_password, reset_password_token, etc.
  def self.ransackable_attributes(auth_object = nil)
    [ "created_at", "email", "id", "updated_at" ]
  end
end
