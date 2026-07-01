class ApplicationController < ActionController::API
  before_action :authorize_request

  def authorize_request
    auth_header = request.headers["Authorization"]

    return head :unauthorized unless auth_header

    token = auth_header.split(" ").last

    if token
      user_id = JsonWebToken.decode(token)
      if User.find_by(id: user_id).present?
        head :ok
      end
    end
  end
  # head :unauthorized
end
