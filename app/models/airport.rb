class Airport < ApplicationRecord
  # 拠点にしている航空会社が残っている空港は削除できないようにする
  has_many :hub_airlines, class_name: "Airline", foreign_key: :hub_airport_code,
                          inverse_of: :hub_airport, dependent: :restrict_with_error

  validates :code, presence: true, uniqueness: true, format: { with: /\A[A-Z]{3}\z/ }
  validates :name, presence: true
  validates :city, presence: true
end
