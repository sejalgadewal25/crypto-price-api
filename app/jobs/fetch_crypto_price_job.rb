# app/jobs/fetch_crypto_price_job.rb
class FetchCryptoPriceJob < ApplicationJob
  queue_as :default

  SYMBOLS = %w[bitcoin ethereum]

  def perform
    SYMBOLS.each do |symbol|
      price = CryptoPriceService.fetch_price(symbol)

      next unless price

      record = CryptoPrice.find_or_initialize_by(symbol: symbol)
      record.update(price: price)
    end
  end
end