class WebhookWorker
  include Sidekiq::Worker

  def perform(task_id, status)
    task = Task.find_by(id: task_id)

    return unless task

    task.update!(status: status)

    Rails.logger.info("Webhook processed for task #{task.id}")
  end
end
