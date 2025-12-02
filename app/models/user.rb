class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :rememberable, :registerable
  attr_accessor :login

  belongs_to :role, optional: true  

  validates :dni, presence: true, uniqueness: true
  # validates :password, presence: true, length: { minimum: 6 }


  def password_required?
    # Solo requiere password si es un registro nuevo o si se envía password
    new_record? || password.present?
  end
end
