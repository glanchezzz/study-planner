class AssignmentsController < ApplicationController
  include DashboardWorkspace
  def create
    assignment = Assignment.new(params.require(:assignment).permit(:subject_id, :title, :due_on, :notes))
    if assignment.save
      redirect_to root_path, notice: "Assignment added."
    else
      flash.now[:alert] = assignment.errors.full_messages.to_sentence
      prepare_workspace(assignment: assignment)
      render "dashboard/index", status: :unprocessable_entity
    end
  end

  def complete
    assignment = Assignment.find(params[:id])
    assignment.update!(completed_at: assignment.completed_at || Time.current)
    redirect_to root_path, notice: "Assignment completed.", status: :see_other
  end

  def reopen
    Assignment.find(params[:id]).update!(completed_at: nil)
    redirect_to root_path, notice: "Assignment reopened.", status: :see_other
  end
end
