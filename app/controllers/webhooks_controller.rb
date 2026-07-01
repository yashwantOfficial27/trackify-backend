class WebhooksController < ApplicationController
  def task_status
    task = Task.find(id: params[:task_id])

    if task
      task.update(status: params[:status])
      render json: { message: "Task updated!" }, status: :ok
    else
      render json: { error: "Task not found" }, status: :not_found
    end
  end

  def task_status_via_webhook
    return head :unauthorized unless valid_secret?

    WebhookWorker.perform_async(params[:task_id], params[:status])

    head :ok
  end

  def valid_secret?
    request.headers["X-WEBHOOK-SECRET"] == "yash_webhook_secret_key"
  end
end
