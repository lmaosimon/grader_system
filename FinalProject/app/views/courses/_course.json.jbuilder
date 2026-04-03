json.extract! course, :id, :class_name, :course_num, :term, :created_at, :updated_at
json.url course_url(course, format: :json)
