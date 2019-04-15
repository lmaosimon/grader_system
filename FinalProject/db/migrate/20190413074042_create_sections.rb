class CreateSections < ActiveRecord::Migration[5.2]
  def change
    create_table :sections do |t|
      t.integer :sectionNum
      t.integer :courseID
      t.integer :profID
      t.integer :studentID

      t.timestamps
    end
  end
end
