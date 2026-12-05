require "test_helper"
class AssignmentTest < ActiveSupport::TestCase
  test "requires subject title and real deadline" do
    assignment = Assignment.new(title: " ", due_on: "invalid")
    assert_not assignment.valid?
    assert assignment.errors[:title].any?
    assert assignment.errors[:due_on].any?
    assert assignment.errors[:subject].any?
  end
  test "overdue excludes completed work" do
    assert_equal [assignments(:overdue)], Assignment.overdue.to_a
  end
  test "subject cannot be removed while it has assignments" do
    assert_not subjects(:ruby).destroy
    assert subjects(:ruby).reload.persisted?
  end
end
