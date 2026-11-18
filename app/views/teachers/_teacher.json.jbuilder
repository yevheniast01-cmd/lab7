json.extract! teacher, :id, :full_name, :position, :department, :email, :created_at, :updated_at
json.url teacher_url(teacher, format: :json)
