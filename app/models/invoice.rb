class Invoice < ApplicationRecord
  has_one_attached :file
  belongs_to :subproject
  belongs_to :creator, class_name: "User", foreign_key: "created_by"

end
