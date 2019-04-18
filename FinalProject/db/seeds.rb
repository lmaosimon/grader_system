# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)

Role.create(role_title: "student")
Role.create(role_title: "professor")
Role.create(role_title: "admin")

user = User.create! :first_name => "Admin", :last_name => "Admin", :buck_id => 000000000000, :role_id => 3, :email => "admin@admin.com", :password => "123456", :password_confirmation => "123456"
