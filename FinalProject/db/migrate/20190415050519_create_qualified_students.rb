class CreateQualifiedStudents < ActiveRecord::Migration[5.2]
  def change
    drop_table :qualified_students, if_exists: true
    create_table :qualified_students do |t|
      t.references :student, foreign_key: true
      t.references :course, foreign_key: true

      t.timestamps
    end
  end
end
