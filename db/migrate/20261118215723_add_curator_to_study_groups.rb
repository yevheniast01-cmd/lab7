class AddCuratorToStudyGroups < ActiveRecord::Migration[8.1]
  def change
    add_reference :study_groups, :curator,
                  foreign_key: { to_table: :teachers },
                  index: { unique: true }
  end
end