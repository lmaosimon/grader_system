class CreateStudents < ActiveRecord::Migration[5.2]
  def change
    create_table :students do |t|
      t.string :lName
      t.string :fName
      t.integer :buckID

      t.timestamps
    end
  end
end
