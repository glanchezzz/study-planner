require "test_helper"
class AssignmentWorkflowTest < ActionDispatch::IntegrationTest
  test "create subject assignment complete and reopen" do
    assert_difference("Subject.count", 1) { post subjects_path, params: { subject: { name: "Databases" } } }
    subject = Subject.find_by!(name: "Databases")
    assert_difference("Assignment.count", 1) do
      post assignments_path, params: { assignment: { subject_id: subject.id, title: "Model a schema", due_on: Date.current + 3, notes: "Practice associations" } }
    end
    assignment = Assignment.find_by!(title: "Model a schema")
    patch complete_assignment_path(assignment)
    assert assignment.reload.completed_at
    first_completion = assignment.completed_at
    patch complete_assignment_path(assignment)
    assert_equal first_completion, assignment.reload.completed_at
    patch reopen_assignment_path(assignment)
    assert_nil assignment.reload.completed_at
  end
  test "filters pending completed and overdue" do
    get root_path
    assert_response :success
    assert_select "h3", text: "Build a controller"
    assert_select "h3", text: "Read routing notes", count: 0
    get root_path, params: { filter: "completed" }
    assert_select "h3", text: "Read routing notes"
    assert_select "h3", text: "Practice arrays", count: 0
    get root_path, params: { filter: "overdue" }
    assert_select "h3", text: "Practice arrays"
    assert_select "h3", text: "Build a controller", count: 0
  end
  test "invalid submissions show useful feedback without persisting" do
    assert_no_difference("Assignment.count") { post assignments_path, params: { assignment: { title: "", subject_id: subjects(:ruby).id, notes: "Keep these notes" } } }
    assert_response :unprocessable_entity
    assert_select "textarea#assignment_notes", "Keep these notes"
    assert_select "[role=alert]", /Title can't be blank/
    assert_no_difference("Subject.count") { post subjects_path, params: { subject: { name: "Ruby" } } }
  end
  test "notes cannot execute markup and missing records return not found" do
    assignments(:upcoming).update!(notes: "<script>alert(1)</script>")
    get root_path
    assert_select ".notes script", count: 0
    patch complete_assignment_path(id: 999999)
    assert_response :not_found
  end
end
