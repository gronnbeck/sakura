# frozen_string_literal: true

module Authentication
  extend ActiveSupport::Concern

  included do
    before_action :set_current_session
    before_action :require_authentication
    helper_method :authenticated?
  end

  class_methods do
    def allow_unauthenticated_access(**options)
      skip_before_action :require_authentication, **options
    end
  end

  private

  def authenticated?
    Current.session.present?
  end

  def require_authentication
    authenticated? || redirect_to(new_session_path)
  end

  def set_current_session
    Current.session = Session.find_by(id: cookies.signed[:sakura_session_id])
  end

  def start_session(user)
    session_record = user.sessions.create!(
      ip_address: request.remote_ip,
      user_agent: request.user_agent
    )
    Current.session = session_record
    cookies.signed[:sakura_session_id] = { value: session_record.id, httponly: true, same_site: :lax, expires: 2.months.from_now }
    session_record
  end

  def terminate_session
    Current.session&.destroy
    cookies.delete(:sakura_session_id)
  end
end
