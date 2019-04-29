class CreateCourses < ActiveRecord::Migration[5.2]
  def change
    create_table :courses do |t|
      t.string :class_name
      t.integer :course_num
      t.string :term

      t.timestamps
    end
  end
end
