json.extract! lesson, :id, :study_group_id, :teacher_id, :subject_id, :classroom_id, :time_slot_id, :day_of_week, :week_type, :lesson_type, :created_at, :updated_at
json.url lesson_url(lesson, format: :json)
