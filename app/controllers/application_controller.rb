
class ApplicationController < ActionController::API
  private
  def bearer_token
    request.headers['Authorization']&.split(' ')&.last
  end
  def current_user
    token = bearer_token
    return nil unless token
    payload = JwtService.decode_access(token)
    @current_user ||= User.find_by(id: payload['sub'])
  rescue
    nil
  end
  def require_auth!
    render json: { error: 'Unauthorized' }, status: :unauthorized unless current_user
  end
end
