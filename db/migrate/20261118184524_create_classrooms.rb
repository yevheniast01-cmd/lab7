class CreateClassrooms < ActiveRecord::Migration[8.1]
  def change
    create_table :classrooms do |t|
      t.string :number
      t.string :building
      t.integer :capacity
      t.string :room_type

      t.timestamps
    end
  end
end
