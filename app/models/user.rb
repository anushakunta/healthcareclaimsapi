
class User < ApplicationRecord
  has_secure_password
  has_many :claims
  validates :email, presence: true, uniqueness: true
end
