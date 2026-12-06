class CreateAirports < ActiveRecord::Migration[8.1]
  def change
    # id: :string        -> 主キーの型を文字列にする（デフォルトは bigint の連番）
    # primary_key: :code -> 主キーのカラム名を id ではなく code にする
    create_table :airports, id: :string, primary_key: :code do |t|
      t.string :name, null: false
      t.string :city, null: false

      t.timestamps

      # IATA空港コードは英大文字3文字。DB側でも不正な値を拒否する
      t.check_constraint "code ~ '^[A-Z]{3}$'", name: "airports_code_format"
    end
  end
end
