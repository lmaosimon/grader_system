class Student < ApplicationRecord
  has_many :section
  has_one :student_application
  has_many :qualified_student
end
