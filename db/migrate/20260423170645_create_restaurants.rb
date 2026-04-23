class CreateRestaurants < ActiveRecord::Migration[8.1]
  # change is always in here
  def change
    # create a table using active record methods
    create_table :restaurants do |t|
      # t.data_type :column_name
      t.string :name
      t.string :address
      t.integer :rating, default: 0

      # creates created_at and updated_at
      t.timestamps
    end
  end
end
