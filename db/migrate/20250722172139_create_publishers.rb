class CreatePublishers < ActiveRecord::Migration[8.0]
  def change
    create_table :publishers do |t|
      t.string :name
      t.string :city
      t.integer :founded_year

      t.timestamps
    end
  end
end
