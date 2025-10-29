
class SettleClaimJob
  include Sidekiq::Job
  sidekiq_options queue: :settlements
  def perform(claim_id)
    claim = Claim.find(claim_id)
    sleep 1
    claim.update!(status: 'settled')
    Rails.cache.delete("claim:#{claim.id}")
  end
end
