class ProjectsController < ApplicationController
  def index
    @project = Project.active.all.order(:id)
    render json: { result: @project }, status: :ok
  end

  def create
    @project = Project.new(project_params)
    @project.trans_flag = "A"

    if @project.save
      render json: { msg: "success" }, status: :ok
    else
      render json: {
        msg: "failed to save",
        errors: @project.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  def show
    project_id = params[:id].to_i
    @project = Project.active.find_by(id: project_id)
    render json: { result: @project }, status: :ok
  end

  def destroy
    project_id = params[:id].to_i
    @project = Project.active.find_by(id: project_id)
    if @project
      @project.update!(trans_flag: "D")
      render json: { msg: "Project deleted successfully, #{@project.name}-#{@project.id}" }, status: :ok
    else
      render json: { error: "Project is not present to delete" }, status: :not_found
    end
  end

  private
  def project_params
    params.require(:project).permit(:name, :description)
  end
end
