class CreateBooks < ActiveRecord::Migration[8.0]
  def change
    create_table :books do |t|
      t.string :title
      t.string :isbn
      t.integer :publication_year
      t.integer :pages
      t.text :description
      t.decimal :rating
      t.references :publisher, null: false, foreign_key: true

      t.timestamps
    end
  end
end
