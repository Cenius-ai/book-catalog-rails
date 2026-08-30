class BooksController < ApplicationController
  def index
    @books = Book.order(:title)
  end

  def show
    @book = Book.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render plain: "Book not found", status: :not_found
  end
end
