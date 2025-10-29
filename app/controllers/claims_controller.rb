
class ClaimsController < ApplicationController
  before_action :require_auth!
  before_action :set_claim, only: [:show, :review, :settle]

  def create
    claim = Claim.new(claim_params.merge(status: 'submitted', user_id: current_user.id))
    if claim.save
      Rails.cache.delete(cache_key(claim.id))
      render json: claim, status: :created
    else
      render json: { errors: claim.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    claim_json = Rails.cache.fetch(cache_key(@claim.id), expires_in: 60.seconds) { @claim.as_json }
    render json: claim_json
  end

  def review
    decision = params[:decision].to_s
    return render(json: { error: 'decision must be approved or rejected' }, status: :unprocessable_entity) unless %w[approved rejected].include?(decision)
    @claim.update!(status: decision)
    Rails.cache.delete(cache_key(@claim.id))
    render json: @claim
  end

  def settle
    return render(json: { error: 'Only approved claims can be settled' }, status: :unprocessable_entity) unless @claim.status == 'approved'
    SettleClaimJob.perform_async(@claim.id)
    Rails.cache.delete(cache_key(@claim.id))
    render json: { message: 'Settlement enqueued', claim_id: @claim.id }
  end

  private
  def set_claim
    @claim = Claim.find(params[:id])
  end
  def claim_params
    params.permit(:member_id, :provider_id, :amount_cents, :diagnosis_code, :service_date)
  end
  def cache_key(id) = "claim:#{id}"
end
