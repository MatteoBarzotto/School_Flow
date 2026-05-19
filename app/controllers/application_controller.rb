class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  helper_method :current_school, :current_user

  private

  def current_school
    @current_school ||= School.includes(:instructors).find_by(slug: "active-academy") || School.includes(:instructors).order(:id).first
  end

  def current_user
    @current_user ||= current_school.users.order(:role, :id).first
  end
end
