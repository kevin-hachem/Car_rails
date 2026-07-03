class Category < ApplicationRecord
  has_many :cars, dependent: :restrict_with_exception
end
