
Rails.application.configure do
  config.cache_store = :redis_cache_store, { url: ENV.fetch('REDIS_URL') }
  config.eager_load = true
end
