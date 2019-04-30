class AddSectionIdToStudentApplications < ActiveRecord::Migration[5.2]
  def change
    add_column :student_applications, :section_id, :integer
  end
end
