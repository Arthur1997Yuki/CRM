# このファイルはDBのテーブル構造を作る「マイグレーション」です。
# rails db:migrate を実行すると、ここに書いた通りのテーブルが作成されます。
class CreateAgents < ActiveRecord::Migration[8.0]
  def change
    create_table :agents do |t|
      # Agents::Agent のフィールドをシンプルな1テーブルにまとめています。
      t.string :name, null: false
      t.string :company_name, null: false
      t.string :company_address
      t.string :company_phone_number
      t.string :contact_first_name
      t.string :contact_last_name
      t.string :contact_email
      t.string :contact_phone_number
      t.string :status
      t.string :rank
      # created_at / updated_at を自動追加します。
      t.timestamps
    end
  end
end
