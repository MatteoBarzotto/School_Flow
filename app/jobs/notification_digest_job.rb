class NotificationDigestJob < ApplicationJob
  queue_as :default

  def perform(school_id)
    school = School.find(school_id)
    NotificationGenerator.new(school).call
  end
end
