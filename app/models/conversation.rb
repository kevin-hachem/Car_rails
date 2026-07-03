class Conversation < ApplicationRecord
  belongs_to :car
  belongs_to :buyer, class_name: "User", inverse_of: :purchased_conversations
  belongs_to :seller, class_name: "User", inverse_of: :sold_conversations

  has_many :messages, dependent: :destroy
end
