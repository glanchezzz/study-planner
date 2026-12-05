class StudySessionsController < ApplicationController
  include DashboardWorkspace
  def create
    study_session = StudySession.new(params.require(:study_session).permit(:subject_id, :studied_on, :minutes, :notes))
    if study_session.save
      redirect_to root_path, notice: "Study session logged. Progress counts."
    else
      flash.now[:alert] = study_session.errors.full_messages.to_sentence
      prepare_workspace(study_session: study_session)
      render "dashboard/index", status: :unprocessable_entity
    end
  end
end
