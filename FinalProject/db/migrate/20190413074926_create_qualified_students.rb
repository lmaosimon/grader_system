class CreateQualifiedStudents < ActiveRecord::Migration[5.2]
  def change
    create_table :qualified_students do |t|
      t.string :CourseNum
      t.string :StudentID

      t.timestamps
    end
  end
end
