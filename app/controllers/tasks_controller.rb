class TasksController < ApplicationController
  def create
    task = Task.new(task_params)
    if task.save
      TaskWorker.perform_async(task.id)
      render json: { result: "Successfully saved" }, status: :ok
    else
      render json: { msg: "Error in creating new record", Error: task.errors.full_messages  }, status: :unprocessable_entity
    end
  end

  def index
    project = Project.find_by(id: params[:project_id])
    # tasks = Task.where(project_id: params[:project_id])
    # binding.pry
    return render json: { Error: "Project Not Found" }, status: :not_found if !project
    render json: { result: project.tasks }, status: :ok
  end

  def show
    task = Task.find_by(id: params[:id].to_i, project_id: params[:project_id].to_i)
    if task
      render json: { result: task }, status: :ok
    else
      render json: { Error: "Task not found" }, status: :not_found
    end
  end

  private

  def task_params
    params.require(:tasks).permit(:name, :description, :project_id)
  end
end
