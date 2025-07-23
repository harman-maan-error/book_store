# app/controllers/genres_controller.rb
class GenresController < ApplicationController
  before_action :set_genre, only: [:show, :books]

  def index
    @genres = Genre.includes(:books).order(:name)
  end

  def show
    @books = @genre.books.includes(:authors, :publisher).page(params[:page])
  end

  def books
    @books = @genre.books.includes(:authors, :publisher, :genres)
                  .order(:title)
                  .page(params[:page])
    
    # Set up filter variables if you have filtering on the books page
    @genres = Genre.all
    @publishers = Publisher.all
  end

  private

  def set_genre
    @genre = Genre.find(params[:id])
  end
end