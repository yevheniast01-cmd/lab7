class CreateTeachers < ActiveRecord::Migration[8.1]
  def change
    create_table :teachers do |t|
      t.string :full_name
      t.string :position
      t.string :department
      t.string :email

      t.timestamps
    end
  end
end
