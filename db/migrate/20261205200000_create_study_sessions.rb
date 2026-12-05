class CreateStudySessions < ActiveRecord::Migration[8.1]
  def change
    create_table :study_sessions do |t|
      t.references :subject, null: false, foreign_key: true
      t.date :studied_on, null: false
      t.integer :minutes, null: false
      t.text :notes
      t.timestamps
    end
    add_index :study_sessions, :studied_on
  end
end
