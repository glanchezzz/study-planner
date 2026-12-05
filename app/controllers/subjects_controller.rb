class SubjectsController < ApplicationController
  def create
    subject = Subject.new(params.require(:subject).permit(:name))
    if subject.save
      redirect_to root_path, notice: "Subject added."
    else
      redirect_to root_path, alert: subject.errors.full_messages.to_sentence
    end
  end
end
