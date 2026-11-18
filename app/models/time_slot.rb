class TimeSlot < ApplicationRecord
  has_many :lessons

  validates :number, presence: true, uniqueness: true,
                     numericality: { only_integer: true, in: 1..8 }
  validates :starts_at, :ends_at, presence: true
end