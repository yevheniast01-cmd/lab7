class Lesson < ApplicationRecord
  belongs_to :study_group
  belongs_to :teacher
  belongs_to :subject
  belongs_to :classroom
  belongs_to :time_slot

  validates :day_of_week, inclusion: { in: 1..6 }
  validates :week_type, inclusion: { in: %w[щотижня чисельник знаменник] }
  validates :lesson_type, inclusion: { in: %w[лекція практичне лабораторне] }

  # перевірка конфліктів розкладу
  validates :time_slot_id, uniqueness: { scope: [:day_of_week, :week_type, :teacher_id] }
  validates :time_slot_id, uniqueness: { scope: [:day_of_week, :week_type, :classroom_id] }
  validates :time_slot_id, uniqueness: { scope: [:day_of_week, :week_type, :study_group_id] }
end