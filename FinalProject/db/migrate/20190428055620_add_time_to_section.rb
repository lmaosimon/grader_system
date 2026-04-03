class AddTimeToSection < ActiveRecord::Migration[5.2]
  def change
    add_column :sections, :start_time, :Time
    add_column :sections, :end_time, :Time
  end
end
