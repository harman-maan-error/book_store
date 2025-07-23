class CreateReviews < ActiveRecord::Migration[8.0]
  def change
    create_table :reviews do |t|
      t.references :book, null: false, foreign_key: true
      t.string :reviewer_name
      t.integer :rating
      t.text :review_text

      t.timestamps
    end
  end
end
