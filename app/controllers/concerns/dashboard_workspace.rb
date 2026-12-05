module DashboardWorkspace
  extend ActiveSupport::Concern

  private

  def prepare_workspace(subject: Subject.new, assignment: Assignment.new, study_session: StudySession.new(studied_on: Date.current))
    @subject = subject
    @assignment = assignment
    @study_session = study_session
    @subjects = Subject.order(:name)
    @study_sessions = StudySession.includes(:subject).order(studied_on: :desc, id: :desc).limit(5)
    @week_minutes = StudySession.this_week.sum(:minutes)
    @week_deadlines = Assignment.pending.where(due_on: Date.current.beginning_of_week..Date.current.end_of_week).group(:due_on).count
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
