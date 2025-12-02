class CreateUserSubprojects < ActiveRecord::Migration[8.1]
  def change
    create_table :user_subprojects do |t|
      t.references :user, null: false, foreign_key: true
      t.references :subproject, null: false, foreign_key: true

      t.timestamps
    end
  end
end
