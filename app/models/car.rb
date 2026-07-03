class Car < ApplicationRecord
  belongs_to :user
  belongs_to :brand
  belongs_to :category
  belongs_to :location

  has_many :car_specs, dependent: :destroy
  has_many :car_images, dependent: :destroy
  has_many :conversations, dependent: :destroy
  has_many :favorites, dependent: :destroy
end
