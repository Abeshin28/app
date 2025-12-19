class CreateFavorites < ActiveRecord::Migration[7.1]
  def change
    create_table :favorites do |t|
      t.string :shop_name
      t.string :shop_address
      t.string :shop_url
      t.float :shop_lat
      t.float :shop_lng

      t.timestamps
    end
  end
end
