class CreateSections < ActiveRecord::Migration[5.2]
  def change
    drop_table :sections, if_exists: true
    create_table :sections do |t|
      t.integer :section_num
      t.integer :student_id
      t.integer :professor_id
      t.references :course, foreign_key: true
      t.timestamps
    end
  end
end
