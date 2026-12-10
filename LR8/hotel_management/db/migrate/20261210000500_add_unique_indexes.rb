class AddUniqueIndexes < ActiveRecord::Migration[7.1]
  def change
    add_index :rooms, :number, unique: true
    add_index :guests, :email, unique: true
  end
end
