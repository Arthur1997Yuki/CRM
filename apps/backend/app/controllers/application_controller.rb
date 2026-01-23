class ApplicationController < ActionController::API
  # 例外をJSONで返して、API利用者が扱いやすい形に統一します。
  rescue_from ActiveRecord::RecordNotFound do
    render_error("not_found", "resource not found", status: :not_found)
  end

  rescue_from ActionController::ParameterMissing do |error|
    render_error("bad_request", error.message, status: :bad_request)
  end

  private

  def render_error(code, message, status:, details: nil)
    # エラーは { error: { code, message, details } } の形に統一します。
    payload = { error: { code: code, message: message } }
    payload[:error][:details] = details if details
    render json: payload, status: status
  end
end
