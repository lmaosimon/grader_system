json.extract! student, :id, :lName, :fName, :buckID, :created_at, :updated_at
json.url student_url(student, format: :json)
