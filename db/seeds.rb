# Opt in to fictional trial data; repeated runs preserve existing records.
if ENV["DEMO_DATA"] == "1"
  ruby = Subject.find_or_create_by!(name: "Web Development")
  databases = Subject.find_or_create_by!(name: "Databases")
  [ [ruby, "Practice Rails validations", Date.current + 2],
    [databases, "Sketch a library schema", Date.current + 4],
    [ruby, "Review routing notes", Date.current - 1] ].each do |subject, title, due_on|
    subject.assignments.find_or_create_by!(title: title) do |assignment|
      assignment.due_on = due_on
      assignment.notes = "Fictional demo assignment. Replace with your own coursework."
    end
  end
  ruby.study_sessions.find_or_create_by!(studied_on: Date.current, notes: "Fictional demo session") do |session|
    session.minutes = 45
  end
end
