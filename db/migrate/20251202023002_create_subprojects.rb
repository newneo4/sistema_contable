class CreateSubprojects < ActiveRecord::Migration[8.1]
  def change
    create_table :subprojects do |t|
      t.references :work_area, null: false, foreign_key: true
      t.string :name
      t.text :description
      t.decimal :budget

      t.timestamps
    end
  end
end
