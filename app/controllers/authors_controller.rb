# app/controllers/authors_controller.rb
class AuthorsController < ApplicationController
  before_action :set_author, only: [:show]

  def index
    @authors = Author.includes(:books)
    
    if params[:search].present?
      @authors = @authors.by_name(params[:search])
    end
    
    if params[:nationality].present?
      @authors = @authors.by_nationality(params[:nationality])
    end

    @authors = @authors.page(params[:page]).per(20)
    @nationalities = Author.distinct.pluck(:nationality).compact.sort
  end

  def show
    @books = @author.books.includes(:publisher, :genres).page(params[:page]).per(8)
  end

  private

  def set_author
    @author = Author.includes(:books).find(params[:id])
  end
end