# app/controllers/publishers_controller.rb
class PublishersController < ApplicationController
  before_action :set_publisher, only: [:show]

  def index
    @publishers = Publisher.includes(:books)
    
    if params[:search].present?
      @publishers = @publishers.where("name ILIKE ?", "%#{params[:search]}%")
    end

    @publishers = @publishers.page(params[:page]).per(15)
  end

  def show
    @books = @publisher.books.includes(:authors, :genres).page(params[:page]).per(10)
  end

  private

  def set_publisher
    @publisher = Publisher.includes(:books).find(params[:id])
  end
end
