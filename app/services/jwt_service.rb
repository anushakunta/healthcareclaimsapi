
class JwtService
  ACCESS_SECRET  = ENV.fetch('JWT_SECRET', 'dev_access')
  REFRESH_SECRET = ENV.fetch('REFRESH_SECRET', 'dev_refresh')

  def self.issue_pair(user_id)
    [encode_access({ sub: user_id }), encode_refresh({ sub: user_id })]
  end

  def self.encode_access(payload, exp = 24.hours.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, ACCESS_SECRET)
  end

  def self.encode_refresh(payload, exp = 7.days.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, REFRESH_SECRET)
  end

  def self.decode_access(token)
    body, = JWT.decode(token, ACCESS_SECRET)
    body
  end

  def self.decode_refresh(token)
    body, = JWT.decode(token, REFRESH_SECRET)
    body
  end
end
