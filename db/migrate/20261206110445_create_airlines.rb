class CreateAirlines < ActiveRecord::Migration[8.1]
  def change
    create_table :airlines, id: :string, primary_key: :code do |t|
      t.string :name, null: false

      # t.references :hub_airport を使うと hub_airport_id という名前になるため、
      # 外部キーのカラムは自分で書く
      t.string :hub_airport_code, null: false

      t.timestamps

      # IATA航空会社コードは英大文字または数字の2文字（例: JL, NH, 7G）
      t.check_constraint "code ~ '^[A-Z0-9]{2}$'", name: "airlines_code_format"
    end

    add_index :airlines, :hub_airport_code

    # airports の主キーは id ではなく code なので primary_key: も指定する
    add_foreign_key :airlines, :airports, column: :hub_airport_code, primary_key: :code
  end
end
