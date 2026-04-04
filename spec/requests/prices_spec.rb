require 'rails_helper'

RSpec.describe "Prices API", type: :request do
  it "returns cached price" do
    CryptoPrice.create(symbol: "bitcoin", price: 60000)

    get "/prices/bitcoin"

    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)["price"].to_f).to eq(60000)
  end

    it "returns last known price when cache exists" do
    CryptoPrice.create(symbol: "bitcoin", price: 45000)  # ADD THIS LINE
    Rails.cache.clear
    Rails.cache.write("price_bitcoin", 45000)

    get "/prices/bitcoin"

    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)["price"].to_f).to eq(45000)
  end
end