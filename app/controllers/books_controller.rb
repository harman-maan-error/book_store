# app/controllers/books_controller.rb
class BooksController < ApplicationController
  before_action :set_book, only: [:show]
  
  def index
    @books = Book.includes(:authors, :publisher, :genres)
    
    # Search functionality - SQLite compatible
    if params[:search].present?
      @books = @books.where("LOWER(title) LIKE ?", "%#{params[:search].downcase}%")
    end
    
    if params[:author].present?
      @books = @books.joins(:authors).where("LOWER(authors.name) LIKE ?", "%#{params[:author].downcase}%")
    end
    
    if params[:genre_id].present?
      @books = @books.joins(:genres).where(genres: { id: params[:genre_id] })
    end
    
    if params[:publisher_id].present?
      @books = @books.where(publisher_id: params[:publisher_id])
    end
    
    # For the filter dropdowns
    @genres = Genre.order(:name)
    @publishers = Publisher.order(:name)
    
    # Use Kaminari pagination
    @books = @books.order(:title).page(params[:page]).per(12)
  end
  
  def show
    @reviews = @book.reviews.order(created_at: :desc)
    @related_books = Book.joins(:genres)
                        .where(genres: { id: @book.genre_ids })
                        .where.not(id: @book.id)
                        .includes(:authors, :publisher)
                        .distinct
                        .limit(5)
  end
  
  private
  
  def set_book
    @book = Book.includes(:authors, :publisher, :genres, :reviews).find_by(id: params[:id])
    redirect_to books_path, alert: "Book not found" unless @book
  end
end