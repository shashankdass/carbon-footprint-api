class CreateScanHistories < ActiveRecord::Migration[8.0]
  def change
    create_table :scan_histories do |t|
      t.references :product, null: false, foreign_key: true
      t.datetime :scanned_at
      t.string :user_ip
      t.text :user_agent

      t.timestamps
    end
  end
end
