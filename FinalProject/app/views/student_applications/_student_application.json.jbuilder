json.extract! student_application, :id, :phone, :interested, :user_id, :created_at, :updated_at
json.url student_application_url(student_application, format: :json)
