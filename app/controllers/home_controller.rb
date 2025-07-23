# app/controllers/home_controller.rb
class HomeController < ApplicationController
  def index
    # Stats for the dashboard cards
    @stats = {
      total_books: Book.count,
      total_authors: Author.count,
      total_publishers: Publisher.count,
      total_genres: Genre.count
    }
    
    # Recent books (last 6 created)
    @recent_books = Book.includes(:authors, :publisher).order(created_at: :desc).limit(6)
    
    # Popular genres with book counts
    @popular_genres = Genre.joins(:books)
                           .group('genres.id')
                           .select('genres.*, COUNT(books.id) as book_count')
                           .order('book_count DESC')
                           .limit(5)
    
    # Top authors with book counts
    @top_authors = Author.joins(:books)
                        .group('authors.id')
                        .select('authors.*, COUNT(books.id) as book_count')
                        .order('book_count DESC')
                        .limit(5)
  end

  def about
    @stats = {
      total_books: Book.count,
      total_authors: Author.count,
      total_publishers: Publisher.count,
      total_genres: Genre.count
    }
  end
end