class Lesson < ApplicationRecord
  DAYS = { 1 => 'Monday', 2 => 'Tuesday', 3 => 'Wednesday',
           4 => 'Thursday', 5 => 'Friday', 6 => 'Saturday' }.freeze
  WEEK_TYPES   = %w[щотижня чисельник знаменник].freeze
  LESSON_TYPES = %w[лекція практичне лабораторне].freeze

  belongs_to :study_group
  belongs_to :teacher
  belongs_to :subject
  belongs_to :classroom
  belongs_to :time_slot

  validates :day_of_week, inclusion: { in: DAYS.keys }
  validates :week_type,   inclusion: { in: WEEK_TYPES }
  validates :lesson_type, inclusion: { in: LESSON_TYPES }

  # перевірка конфліктів розкладу
  validates :time_slot_id, uniqueness: { scope: [:day_of_week, :week_type, :teacher_id],
                                         message: 'is already taken by this teacher' }
  validates :time_slot_id, uniqueness: { scope: [:day_of_week, :week_type, :classroom_id],
                                         message: 'is already taken in this classroom' }
  validates :time_slot_id, uniqueness: { scope: [:day_of_week, :week_type, :study_group_id],
                                         message: 'is already taken by this group' }

  # ФВ9: аудиторія має вміщати групу
  validate :classroom_fits_group

  private

  def classroom_fits_group
    return unless classroom && study_group
    if study_group.students_count.to_i > classroom.capacity.to_i
      errors.add(:classroom, 'is too small for the group (' + classroom.capacity.to_s + ' seats)')
    end
  end
end