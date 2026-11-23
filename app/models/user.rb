class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { student: 0, teacher: 1, dispatcher: 2 }, default: :student

  validates :full_name, presence: true
end