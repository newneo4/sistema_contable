json.extract! user_subproject, :id, :user_id, :subproject_id, :created_at, :updated_at
json.url user_subproject_url(user_subproject, format: :json)
