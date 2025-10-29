
class CreateClaims < ActiveRecord::Migration[6.1]
  def change
    create_table :claims do |t|
      t.references :user, null: false, foreign_key: true
      t.string :member_id, null: false
      t.string :provider_id, null: false
      t.integer :amount_cents, null: false, default: 0
      t.string :diagnosis_code
      t.date :service_date, null: false
      t.string :status, null: false, default: 'submitted'
      t.timestamps
    end
    add_index :claims, :status
    add_index :claims, :member_id
    add_index :claims, :provider_id
  end
end
