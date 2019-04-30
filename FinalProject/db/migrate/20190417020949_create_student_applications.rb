class CreateStudentApplications < ActiveRecord::Migration[5.2]
  def change
    create_table :student_applications do |t|
      t.string :phone
      t.string :interested
      t.references :user, foreign_key: true
      t.timestamps
    end
  end
end
