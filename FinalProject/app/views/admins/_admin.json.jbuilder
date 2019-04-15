json.extract! admin, :id, :fName, :lName, :email, :password, :created_at, :updated_at
json.url admin_url(admin, format: :json)
