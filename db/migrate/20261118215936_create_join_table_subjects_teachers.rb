class CreateJoinTableSubjectsTeachers < ActiveRecord::Migration[8.1]
  def change
    create_join_table :subjects, :teachers do |t|
      t.index [:subject_id, :teacher_id], unique: true
    end
  end
end