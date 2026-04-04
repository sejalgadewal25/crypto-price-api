# app/services/crypto_price_service.rb
class CryptoPriceService
  include HTTParty
  base_uri 'https://api.coingecko.com/api/v3'

  API_KEY = "CG-u5ZvsvVpyous4vka8YZcQcAr"

  def self.fetch_price(symbol)
    response = get("/simple/price", query: {
      ids: symbol,
      vs_currencies: "usd",
      x_cg_demo_api_key: API_KEY
    })

    if response.success?
      response[symbol]["usd"]
    else
      nil
    end
  rescue => e
    Rails.logger.error("API Error: #{e.message}")
    nil
  end
end