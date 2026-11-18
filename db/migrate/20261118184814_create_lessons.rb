class CreateLessons < ActiveRecord::Migration[8.1]
  def change
    create_table :lessons do |t|
      t.references :study_group, null: false, foreign_key: true
      t.references :teacher, null: false, foreign_key: true
      t.references :subject, null: false, foreign_key: true
      t.references :classroom, null: false, foreign_key: true
      t.references :time_slot, null: false, foreign_key: true
      t.integer :day_of_week
      t.string :week_type
      t.string :lesson_type

      t.timestamps
    end
  end
end
