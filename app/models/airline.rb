class Airline < ApplicationRecord
  # 関連名から推測される設定と、実際のテーブルの違いを1つずつ教える
  #   class_name:  hub_airport から推測される HubAirport クラスではなく Airport を使う
  #   foreign_key: 推測される hub_airport_id ではなく hub_airport_code を使う
  # 参照先の主キー（primary_key:）は Airport.primary_key から "code" が自動で使われる
  belongs_to :hub_airport, class_name: "Airport", foreign_key: :hub_airport_code, inverse_of: :hub_airlines

  validates :code, presence: true, uniqueness: true, format: { with: /\A[A-Z0-9]{2}\z/ }
  validates :name, presence: true
end
