class SubjectsController < ApplicationController
  include DashboardWorkspace
  def create
    subject = Subject.new(params.require(:subject).permit(:name))
    if subject.save
      redirect_to root_path, notice: "Subject added."
    else
      flash.now[:alert] = subject.errors.full_messages.to_sentence
      prepare_workspace(subject: subject)
      render "dashboard/index", status: :unprocessable_entity
    end
  end
end
