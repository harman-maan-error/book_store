# db/seeds.rb
require 'faker'

# Clear existing data
puts "Clearing existing data..."
BookReadingList.destroy_all
BookGenre.destroy_all
BookAuthor.destroy_all
Review.destroy_all
ReadingList.destroy_all
Book.destroy_all
Author.destroy_all
Publisher.destroy_all
Genre.destroy_all

puts "Creating Publishers..."
publishers = []
10.times do
  publishers << Publisher.create!(
    name: "#{Faker::Company.name} #{['Publishing', 'Books', 'Press', 'Publications'].sample}",
    city: Faker::Address.city,
    founded_year: Faker::Number.between(from: 1800, to: 2020)
  )
end
puts "Created #{publishers.count} publishers"

puts "Creating Authors..."
authors = []
40.times do
  birth_date = Faker::Date.birthday(min_age: 25, max_age: 95)
  authors << Author.create!(
    name: Faker::Name.name,
    birth_date: birth_date,
    nationality: Faker::Address.country,
    biography: Faker::Lorem.paragraph(sentence_count: 4)
  )
end
puts "Created #{authors.count} authors"

puts "Creating Genres..."
genre_names = [
  'Fiction', 'Mystery', 'Romance', 'Science Fiction', 'Fantasy', 
  'Biography', 'History', 'Self-Help', 'Business', 'Philosophy',
  'Poetry', 'Drama', 'Adventure', 'Horror', 'Comedy'
]

genres = []
genre_names.each do |genre_name|
  genres << Genre.create!(
    name: genre_name,
    description: Faker::Lorem.sentence(word_count: 10)
  )
end
puts "Created #{genres.count} genres"

puts "Creating Books..."
books = []
80.times do
  # Generate valid ISBN (10 or 13 digits)
  isbn = if [true, false].sample
    # Generate 10-digit ISBN
    9.times.map { rand(10) }.join + rand(10).to_s
  else
    # Generate 13-digit ISBN
    13.times.map { rand(10) }.join
  end
  
  book = Book.create!(
    title: Faker::Book.title,
    isbn: isbn,
    publication_year: Faker::Number.between(from: 1900, to: Date.current.year),
    pages: Faker::Number.between(from: 50, to: 1200),
    description: Faker::Lorem.paragraphs(number: 3).join("\n\n"),
    rating: Faker::Number.decimal(l_digits: 1, r_digits: 1).clamp(0.0, 5.0),
    publisher: publishers.sample
  )
  books << book
end
puts "Created #{books.count} books"

puts "Creating Book-Author associations..."
book_author_count = 0
books.each do |book|
  # Each book gets 1-3 authors
  num_authors = [1, 1, 1, 2, 2, 3].sample
  selected_authors = authors.sample(num_authors)
  
  selected_authors.each do |author|
    BookAuthor.create!(book: book, author: author)
    book_author_count += 1
  end
end
puts "Created #{book_author_count} book-author associations"

puts "Creating Book-Genre associations..."
book_genre_count = 0
books.each do |book|
  # Each book gets 1-3 genres
  num_genres = [1, 1, 2, 2, 3].sample
  selected_genres = genres.sample(num_genres)
  
  selected_genres.each do |genre|
    BookGenre.create!(book: book, genre: genre)
    book_genre_count += 1
  end
end
puts "Created #{book_genre_count} book-genre associations"

puts "Creating Reviews..."
reviews = []
# Create 2-5 reviews for random books
selected_books = books.sample(40)
selected_books.each do |book|
  review_count = Faker::Number.between(from: 1, to: 5)
  review_count.times do
    reviews << Review.create!(
      book: book,
      reviewer_name: Faker::Name.name,
      rating: Faker::Number.between(from: 1, to: 5),
      review_text: Faker::Lorem.sentences(number: Faker::Number.between(from: 2, to: 6)).join(" ")
    )
  end
end
puts "Created #{reviews.count} reviews"

puts "Creating Reading Lists..."
reading_lists = []
8.times do
  reading_lists << ReadingList.create!(
    name: "#{Faker::Adjective.positive.capitalize} #{['Books', 'Reads', 'Collection', 'Library', 'Picks'].sample}",
    description: Faker::Lorem.sentence(word_count: 8)
  )
end
puts "Created #{reading_lists.count} reading lists"

puts "Creating Reading List-Book associations..."
book_reading_list_count = 0
reading_lists.each do |list|
  # Each list gets 5-15 books
  num_books = Faker::Number.between(from: 5, to: 15)
  selected_books = books.sample(num_books)
  
  selected_books.each do |book|
    BookReadingList.create!(reading_list: list, book: book)
    book_reading_list_count += 1
  end
end
puts "Created #{book_reading_list_count} reading list-book associations"

# Print summary
puts "\n" + "="*50
puts "DATABASE SEEDED SUCCESSFULLY!"
puts "="*50
puts "Publishers: #{Publisher.count}"
puts "Authors: #{Author.count}"
puts "Genres: #{Genre.count}"
puts "Books: #{Book.count}"
puts "Reviews: #{Review.count}"
puts "Reading Lists: #{ReadingList.count}"
puts "Book-Author associations: #{BookAuthor.count}"
puts "Book-Genre associations: #{BookGenre.count}"
puts "Book-ReadingList associations: #{BookReadingList.count}"
puts "-" * 50
total_records = Publisher.count + Author.count + Genre.count + Book.count + 
                Review.count + ReadingList.count + BookAuthor.count + 
                BookGenre.count + BookReadingList.count
puts "TOTAL RECORDS: #{total_records}"
puts "="*50