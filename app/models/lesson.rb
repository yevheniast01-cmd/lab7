class Lesson < ApplicationRecord
  belongs_to :study_group
  belongs_to :teacher
  belongs_to :subject
  belongs_to :classroom
  belongs_to :time_slot
end
