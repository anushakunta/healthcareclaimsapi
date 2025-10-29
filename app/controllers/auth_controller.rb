
class AuthController < ApplicationController
  def signup
    user = User.new(user_params)
    if user.save
      render json: { message: 'User created' }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end
  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      access, refresh = JwtService.issue_pair(user.id)
      user.update!(refresh_token: refresh)
      render json: { access_token: access, refresh_token: refresh }
    else
      render json: { error: 'Invalid credentials' }, status: :unauthorized
    end
  end
  def refresh
    refresh = params[:refresh_token].to_s
    return render json: { error: 'Missing refresh_token' }, status: :unprocessable_entity if refresh.blank?
    payload = JwtService.decode_refresh(refresh)
    user = User.find_by(id: payload['sub'])
    return render json: { error: 'Invalid user' }, status: :unauthorized unless user
    return render json: { error: 'Refresh token mismatch' }, status: :unauthorized unless user.refresh_token == refresh
    access, new_refresh = JwtService.issue_pair(user.id)
    user.update!(refresh_token: new_refresh)
    render json: { access_token: access, refresh_token: new_refresh }
  rescue JWT::DecodeError
    render json: { error: 'Invalid refresh token' }, status: :unauthorized
  end
  private
  def user_params
    params.permit(:email, :password, :password_confirmation)
  end
end
