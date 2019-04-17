class CreateRoles < ActiveRecord::Migration[5.2]
  def change
    drop_table :student, if_exists: true
    drop_table :professor, if_exists: true
    drop_table :admin, if_exists: true
    create_table :roles do |t|
      t.string :role_title
      t.timestamps
    end
  end
end
