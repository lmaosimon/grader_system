class Section < ApplicationRecord
  belongs_to :professor
  belongs_to :student
  belongs_to :course
end
