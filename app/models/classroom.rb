class Classroom < ApplicationRecord
  has_many :lessons

  validates :number, presence: true
  validates :capacity, numericality: { only_integer: true, greater_than: 0 }
end