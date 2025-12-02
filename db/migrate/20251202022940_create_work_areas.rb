class CreateWorkAreas < ActiveRecord::Migration[8.1]
  def change
    create_table :work_areas do |t|
      t.string :name
      t.text :description

      t.timestamps
    end
  end
end
