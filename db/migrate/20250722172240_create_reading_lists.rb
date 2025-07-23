class CreateReadingLists < ActiveRecord::Migration[8.0]
  def change
    create_table :reading_lists do |t|
      t.string :name
      t.text :description

      t.timestamps
    end
  end
end
