# app/models/author.rb
class Author < ApplicationRecord
  has_many :book_authors, dependent: :destroy
  has_many :books, through: :book_authors

  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :nationality, presence: true
  validates :birth_date, presence: true

  scope :by_name, ->(name) { where("name ILIKE ?", "%#{name}%") }
  scope :by_nationality, ->(nationality) { where("nationality ILIKE ?", "%#{nationality}%") }

  def book_count
    books.count
  end

  def age
    return nil unless birth_date
    Date.current.year - birth_date.year
  end
end

# app/models/publisher.rb
class Publisher < ApplicationRecord
  has_many :books, dependent: :destroy

  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :city, presence: true
  validates :founded_year, presence: true, numericality: { greater_than: 1400, less_than_or_equal_to: Date.current.year }

  def book_count
    books.count
  end

  def years_in_business
    Date.current.year - founded_year
  end
end

# app/models/genre.rb
class Genre < ApplicationRecord
  has_many :book_genres, dependent: :destroy
  has_many :books, through: :book_genres

  validates :name, presence: true, uniqueness: true, length: { minimum: 2, maximum: 50 }

  def book_count
    books.count
  end
end

# app/models/book_author.rb
class BookAuthor < ApplicationRecord
  belongs_to :book
  belongs_to :author

  validates :book_id, uniqueness: { scope: :author_id }
end

# app/models/book_genre.rb
class BookGenre < ApplicationRecord
  belongs_to :book
  belongs_to :genre

  validates :book_id, uniqueness: { scope: :genre_id }
end

# app/models/review.rb
class Review < ApplicationRecord
  belongs_to :book

  validates :reviewer_name, presence: true, length: { minimum: 2, maximum: 50 }
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :review_text, presence: true, length: { minimum: 10, maximum: 1000 }
end

# app/models/reading_list.rb
class ReadingList < ApplicationRecord
  has_many :book_reading_lists, dependent: :destroy
  has_many :books, through: :book_reading_lists

  validates :name, presence: true, length: { minimum: 2, maximum: 100 }

  def book_count
    books.count
  end
end

# app/models/book_reading_list.rb
class BookReadingList < ApplicationRecord
  belongs_to :book
  belongs_to :reading_list

  validates :book_id, uniqueness: { scope: :reading_list_id }
end