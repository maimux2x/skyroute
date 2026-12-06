class Airport < ApplicationRecord
  validates :code, presence: true, uniqueness: true, format: { with: /\A[A-Z]{3}\z/ }
  validates :name, presence: true
  validates :city, presence: true
end
