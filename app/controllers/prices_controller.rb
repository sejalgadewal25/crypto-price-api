
# app/controllers/prices_controller.rb
class PricesController < ApplicationController
  def show
    symbol = params[:symbol]

    price = Rails.cache.fetch("price_#{symbol}", expires_in: 5.minutes) do
      record = CryptoPrice.find_by(symbol: symbol)
      record&.price
    end

    if price
      render json: { symbol: symbol, price: price }
    else
      render json: { error: "Price not available" }, status: :not_found
    end
  end
end