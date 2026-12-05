class CreateStudyWorkspace < ActiveRecord::Migration[8.1]
  def change
    create_table :subjects do |t|
      t.string :name, null: false
      t.timestamps
    end
    add_index :subjects, :name, unique: true
    create_table :assignments do |t|
      t.references :subject, null: false, foreign_key: true
      t.string :title, null: false
      t.date :due_on, null: false
      t.text :notes
      t.datetime :completed_at
      t.timestamps
    end
    add_index :assignments, [:completed_at, :due_on]
  end
end
