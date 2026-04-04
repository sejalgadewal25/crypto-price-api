# Crypto Price API

## Features
- Fetch crypto prices using CoinGecko API
- Background job using Sidekiq
- Caching using Rails cache
- RSpec test coverage

## API Endpoint
GET /prices/:symbol

Example:
GET /prices/bitcoin

Response:
{
  "symbol": "bitcoin",
  "price": 45000
}

## Tech Stack
- Ruby on Rails
- Sidekiq
- Redis
- HTTParty
- RSpec
