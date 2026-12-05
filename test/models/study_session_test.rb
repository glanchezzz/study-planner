require "test_helper"
class StudySessionTest < ActiveSupport::TestCase
  test "requires real past or present date and bounded whole minutes" do
    session = StudySession.new(subject: subjects(:ruby), studied_on: Date.current, minutes: 45)
    assert session.valid?
    [0, -5, 721, "2.5"].each do |minutes|
      session.minutes = minutes
      assert_not session.valid?, "Accepted duration #{minutes}"
    end
    session.minutes = 45
    session.studied_on = Date.current + 1
    assert_not session.valid?
    session.studied_on = "invalid"
    assert_not session.valid?
  end
  test "weekly totals begin Monday and exclude previous Sunday" do
    travel_to Time.zone.local(2026, 12, 10, 12) do
      StudySession.create!(subject: subjects(:ruby), studied_on: Date.new(2026, 12, 7), minutes: 45)
      StudySession.create!(subject: subjects(:ruby), studied_on: Date.new(2026, 12, 10), minutes: 30)
      StudySession.create!(subject: subjects(:ruby), studied_on: Date.new(2026, 12, 6), minutes: 120)
      assert_equal 75, StudySession.this_week.sum(:minutes)
    end
  end
  test "subjects with study history cannot be removed" do
    subject = Subject.create!(name: "History")
    subject.study_sessions.create!(studied_on: Date.current, minutes: 20)
    assert_not subject.destroy
    assert subject.reload.persisted?
  end
end
