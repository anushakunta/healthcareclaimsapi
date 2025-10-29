
class Claim < ApplicationRecord
  belongs_to :user
  validates :member_id, :provider_id, :amount_cents, :service_date, presence: true
  validates :amount_cents, numericality: { greater_than_or_equal_to: 0 }
  def as_json(options = {})
    super(only: [:id, :member_id, :provider_id, :amount_cents, :diagnosis_code, :service_date, :status, :created_at, :updated_at])
  end
end
