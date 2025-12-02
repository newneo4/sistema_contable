json.extract! invoice, :id, :subproject_id, :file, :supplier, :amount, :date, :notes, :created_by, :created_at, :updated_at
json.url invoice_url(invoice, format: :json)
