# class User < ApplicationRecord
#   # Include default devise modules. Others available are:
#   # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
#   devise :database_authenticatable, :registerable,
#          :recoverable, :rememberable, :validatable
# end


class User < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher
  devise :database_authenticatable, :registerable,
         :jwt_authenticatable,
         jwt_revocation_strategy: self

  has_one  :cart, dependent: :destroy
  has_many :cart_items, through: :cart
  enum role: { user: 'user', admin: 'admin' }

  after_create :create_cart
  private
  def create_cart = Cart.create(user: self)
end