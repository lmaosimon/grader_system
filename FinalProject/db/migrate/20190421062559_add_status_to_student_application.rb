class AddStatusToStudentApplication < ActiveRecord::Migration[5.2]
  def change
    add_column :student_applications, :status, :string, :default => "PENDING"
  end
end
