class PagesController < ApplicationController
  def home
    @featured_products = Product.available.in_stock.limit(3)
    @recent_reviews = Review.verified.recent.limit(6)
  end
end
