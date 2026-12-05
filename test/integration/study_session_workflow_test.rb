require "test_helper"
class StudySessionWorkflowTest < ActionDispatch::IntegrationTest
  test "logs study sessions and displays weekly progress" do
    assert_difference("StudySession.count", 1) do
      post study_sessions_path, params: { study_session: { subject_id: subjects(:ruby).id, studied_on: Date.current, minutes: 45, notes: "Practiced validations" } }
    end
    follow_redirect!
    assert_response :success
    assert_select ".stats article:last-child strong", "45"
    assert_select ".session-list", /Practiced validations/
  end
  test "rejects future and invalid duration sessions" do
    assert_no_difference("StudySession.count") do
      post study_sessions_path, params: { study_session: { subject_id: subjects(:ruby).id, studied_on: Date.current + 1, minutes: 0 } }
    end
    assert_response :unprocessable_entity
    assert_select "input#study_session_minutes[value=\"0\"]"
    assert_select "[role=alert]", /cannot be in the future/
  end
end
