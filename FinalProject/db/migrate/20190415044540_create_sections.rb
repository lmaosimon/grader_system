class CreateSections < ActiveRecord::Migration[5.2]
  def change
    drop_table :sections, if_exists: true
    create_table :sections do |t|
      t.integer :section_num
      t.references :course, foreign_key: true
      t.references :student, foreign_key: true
      t.references :professor, foreign_key: true
      t.timestamps
    end
  end
end
