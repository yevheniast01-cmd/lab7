class CreateTimeSlots < ActiveRecord::Migration[8.1]
  def change
    create_table :time_slots do |t|
      t.integer :number
      t.time :starts_at
      t.time :ends_at

      t.timestamps
    end
  end
end
