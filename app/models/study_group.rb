class StudyGroup < ApplicationRecord
  has_many :lessons
  belongs_to :curator, class_name: :Teacher, optional: true

  validates :name, presence: true, uniqueness: true
  validates :course, numericality: { only_integer: true, in: 1..6 }
  validates :students_count, numericality: { only_integer: true, greater_than: 0 }
end