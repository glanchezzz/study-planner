class StudySessionsController < ApplicationController
  def create
    study_session = StudySession.new(params.require(:study_session).permit(:subject_id, :studied_on, :minutes, :notes))
    if study_session.save
      redirect_to root_path, notice: "Study session logged. Progress counts."
    else
      redirect_to root_path, alert: study_session.errors.full_messages.to_sentence
    end
  end
end
