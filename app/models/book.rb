# app/models/book.rb
class Book < ApplicationRecord
  # Associations
  belongs_to :publisher
  has_many :book_authors, dependent: :destroy
  has_many :authors, through: :book_authors
  has_many :book_genres, dependent: :destroy
  has_many :genres, through: :book_genres
  has_many :reviews, dependent: :destroy
  has_many :book_reading_lists, dependent: :destroy
  has_many :reading_lists, through: :book_reading_lists

  # Validations
  validates :title, presence: true, length: { minimum: 1, maximum: 255 }
  validates :isbn, presence: true, uniqueness: true, format: { with: /\A\d{10}(\d{3})?\z/, message: "must be 10 or 13 digits" }
  validates :publication_year, presence: true, numericality: { greater_than: 1000, less_than_or_equal_to: Date.current.year }
  validates :pages, presence: true, numericality: { greater_than: 0 }
  validates :rating, numericality: { greater_than_or_equal_to: 0.0, less_than_or_equal_to: 5.0 }, allow_nil: true

  # Scopes for searching
  scope :by_title, ->(title) { where("title ILIKE ?", "%#{title}%") }
  scope :by_author, ->(author_name) { joins(:authors).where("authors.name ILIKE ?", "%#{author_name}%") }
  scope :by_genre, ->(genre_id) { joins(:genres).where(genres: { id: genre_id }) }
  scope :published_between, ->(start_year, end_year) { where(publication_year: start_year..end_year) }

  def average_rating
    return 0.0 if reviews.empty?
    reviews.average(:rating).round(1)
  end

  def display_authors
    authors.map(&:name).join(", ")
  end

  def display_genres
    genres.map(&:name).join(", ")
  end
end