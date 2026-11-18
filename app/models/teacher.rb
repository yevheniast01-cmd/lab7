class Teacher < ApplicationRecord
  has_many :lessons
  has_one :curated_group, class_name: :StudyGroup, foreign_key: :curator_id
  has_many :subjects_teachers
  has_many :subjects, through: :subjects_teachers

  validates :full_name, presence: true
  validates :email, presence: true, uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
end