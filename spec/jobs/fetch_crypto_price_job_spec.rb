# spec/jobs/fetch_crypto_price_job_spec.rb
require 'rails_helper'

RSpec.describe FetchCryptoPriceJob, type: :job do
  it "stores price when API returns value" do
    allow(CryptoPriceService).to receive(:fetch_price).and_return(50000)

    described_class.perform_now

    expect(CryptoPrice.first.price).to eq(50000)
  end

  it "does not update when API fails" do
    CryptoPrice.create(symbol: "bitcoin", price: 40000)

    allow(CryptoPriceService).to receive(:fetch_price).and_return(nil)

    described_class.perform_now

    expect(CryptoPrice.first.price).to eq(40000)
  end
end