class Subject < ApplicationRecord
  has_many :lessons
  has_many :subjects_teachers
  has_many :teachers, through: :subjects_teachers

  validates :name, presence: true, uniqueness: true
  validates :hours, numericality: { only_integer: true, greater_than: 0 }
end