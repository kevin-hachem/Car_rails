class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :cars, dependent: :destroy
  has_many :purchased_conversations,
           class_name: "Conversation",
           foreign_key: :buyer_id,
           inverse_of: :buyer,
           dependent: :destroy
  has_many :sold_conversations,
           class_name: "Conversation",
           foreign_key: :seller_id,
           inverse_of: :seller,
           dependent: :destroy
  has_many :messages,
           foreign_key: :sender_id,
           inverse_of: :sender,
           dependent: :destroy
  has_many :favorites, dependent: :destroy
end
