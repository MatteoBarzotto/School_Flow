class NotificationsController < ApplicationController
  def update
    notification = current_school.notifications.find(params[:id])
    notification.update!(read_at: Time.current)

    redirect_back fallback_location: root_path, notice: "Powiadomienie zostało oznaczone jako przeczytane."
  end
end
