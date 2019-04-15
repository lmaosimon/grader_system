class CreateStudentApplications < ActiveRecord::Migration[5.2]
  def change
    create_table :student_applications do |t|
      t.integer :phone
      t.string :intrested
      t.integer :studentID

      t.timestamps
    end
  end
end
