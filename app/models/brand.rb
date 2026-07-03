class Brand < ApplicationRecord
  has_many :cars, dependent: :restrict_with_exception
end
