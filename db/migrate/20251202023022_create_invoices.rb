class CreateInvoices < ActiveRecord::Migration[8.1]
  def change
    create_table :invoices do |t|
      t.references :subproject, null: false, foreign_key: true
      t.string :file
      t.string :supplier
      t.decimal :amount
      t.date :date
      t.text :notes
      t.integer :created_by

      t.timestamps
    end
  end
end
