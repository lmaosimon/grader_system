json.extract! student_application, :id, :phone, :intrested, :studentID, :created_at, :updated_at
json.url student_application_url(student_application, format: :json)
