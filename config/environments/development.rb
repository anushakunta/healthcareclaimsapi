
Rails.application.configure do
  config.cache_store = :redis_cache_store, { url: ENV.fetch('REDIS_URL', 'redis://localhost:6379/0') }
  config.consider_all_requests_local = true
  config.eager_load = false
end
