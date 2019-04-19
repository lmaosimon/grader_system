class CreateProfessors < ActiveRecord::Migration[5.2]
  def change
    create_table :professors do |t|
      t.string :fName
      t.string :lName

      t.timestamps
    end
  end
end
