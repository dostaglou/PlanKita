module ApplicationHelper
  def turbo_native_app?
    return false unless request

    turbo_native_header = request.headers["X-Turbo-Native"].to_s
    return true if turbo_native_header.present?

    request.user_agent.to_s.downcase.include?("turbo native")
  end
end
