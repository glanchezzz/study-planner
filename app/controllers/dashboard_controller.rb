class DashboardController < ApplicationController
  def index
    @subjects = Subject.order(:name)
    @study_session = StudySession.new(studied_on: Date.current)
    @study_sessions = StudySession.includes(:subject).order(studied_on: :desc, id: :desc).limit(5)
    @week_minutes = StudySession.this_week.sum(:minutes)
    @assignment = Assignment.new
    @subject = Subject.new
    @filter = %w[all pending completed overdue week].include?(params[:filter]) ? params[:filter] : "pending"
    @assignments = Assignment.includes(:subject).order(:due_on, :id)
    @assignments = case @filter
    when "pending" then @assignments.pending
    when "completed" then @assignments.where.not(completed_at: nil)
    when "overdue" then @assignments.overdue
    when "week" then @assignments.due_this_week
    else @assignments
    end
    @pending_count = Assignment.pending.count
    @overdue_count = Assignment.overdue.count
    @completed_count = Assignment.where.not(completed_at: nil).count
  end
end
