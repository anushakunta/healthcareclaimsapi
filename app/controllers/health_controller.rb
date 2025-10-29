class HealthController < ApplicationController; def show; render json: { status: 'ok', time: Time.now.utc }; end; end
