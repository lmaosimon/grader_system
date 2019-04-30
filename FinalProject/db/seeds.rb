# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)
admin = User.create! :first_name => "Admin", :last_name => "Admin", :buck_id => 000000000000, :role => "ADMIN", :email => "admin@admin.com", :phone => "614555555", :password => "123456", :password_confirmation => "123456"
student = User.create! :first_name => "Student", :last_name => "Student", :buck_id => 11111111111, :role => "STUDENT", :email => "student@student.com", :phone => "8888888888", :password => "123456", :password_confirmation => "123456"
teacher = User.create! :first_name => "Teacher", :last_name => "Teacher", :buck_id => 22222222222, :role => "PROFESSOR", :email => "teacher@teacher.com", :phone => "999999999", :password => "123456", :password_confirmation => "123456"
course = Course.create! :class_name => "Software I", :course_num => "2221", :term => "AU"
section = Section.create! :section_num => "1111", :course_id => "1", :professor_id => "3", :days => "MWF", start_time: Time.utc(2000, "jan", 1, 20, 15, 1), end_time: Time.utc(2000, "jan", 1, 21, 15, 1)
