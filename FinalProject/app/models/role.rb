class Role < ApplicationRecord
  validates_uniqueness_of :role_title
end
