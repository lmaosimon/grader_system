# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)
demo_password = "ChangeMe123!"
admin = User.create! :first_name => "Admin", :last_name => "Demo", :buck_id => 000000000000, :role => "ADMIN", :email => "admin.demo@example.edu", :phone => "6145550101", :password => demo_password, :password_confirmation => demo_password
student = User.create! :first_name => "Student", :last_name => "Demo", :buck_id => 11111111111, :role => "STUDENT", :email => "student.demo@example.edu", :phone => "6145550102", :password => demo_password, :password_confirmation => demo_password
teacher = User.create! :first_name => "Teacher", :last_name => "Demo", :buck_id => 22222222222, :role => "PROFESSOR", :email => "teacher.demo@example.edu", :phone => "6145550103", :password => demo_password, :password_confirmation => demo_password
course = Course.create! :class_name => "Software I", :course_num => "2221", :term => "AU"
section = Section.create! :section_num => "1111", :course_id => "1", :professor_id => "3", :days => "MWF", start_time: Time.utc(2000, "jan", 1, 20, 15, 1), end_time: Time.utc(2000, "jan", 1, 21, 15, 1)
