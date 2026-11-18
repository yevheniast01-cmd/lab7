class CreateStudyGroups < ActiveRecord::Migration[8.1]
  def change
    create_table :study_groups do |t|
      t.string :name
      t.integer :course
      t.string :speciality
      t.integer :students_count

      t.timestamps
    end
  end
end
