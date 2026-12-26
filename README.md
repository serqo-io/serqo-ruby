# Serqo Ruby SDK

Official Ruby client for the [Serqo Search API](https://serqo.io?utm_source=github&utm_medium=readme&utm_campaign=sdk-ruby&utm_content=readme_signup). Retrieve clean, structured Google & Bing SERP results in JSON with zero proxy setup. New accounts get 500 one-time credits on [serqo.io](https://serqo.io?utm_source=github&utm_medium=readme&utm_campaign=sdk-ruby&utm_content=readme_signup).

Requires Ruby 3.1 or later and uses the standard library without external dependencies.

## Install

```sh
gem install serqo
```

## Quick start

```ruby
require "serqo"

client = Serqo::Client.new(api_key: ENV.fetch("SERQO_API_KEY"))

# Web Search
response = client.search({
  "q" => "espresso machines",
  "engine" => "google",
  "type" => "web",
  "gl" => "us",
  "hl" => "en"
})

puts response.dig("data", "results")
puts "Request ID: #{response.fetch('requestId')}"

# Autocomplete / Search Suggestions
suggestions = client.autocomplete({
  "q" => "artificial intell",
  "engine" => "google",
  "gl" => "us",
  "hl" => "en"
})

suggestions.dig("data", "suggestions")&.each do |item|
  puts item["text"]
end
```

Keep the API key in server-side configuration. Methods return the full response envelope as hashes.

## Methods and errors

- `search(query, idempotency_key: nil)` sends `POST /v1/search`.
- `autocomplete(query, idempotency_key: nil)` sends `POST /v1/autocomplete` for real-time query suggestions or expansion.
- `engines`, `me`, and `health` call the corresponding endpoints.
- API failures raise `Serqo::Error` with `status`, `code`, `request_id`, `retryable`, `retry_after_ms`, and `details`.
- The client never retries searches automatically. Reuse an idempotency key only with identical parameters within 24 hours.
- Only `desktop` is supported for `device`, and only `web`, `images`, `videos`, and `news` search types are currently available. Pass both `gl` and `hl` for fixed-market results. See the [Serqo API Documentation](https://serqo.io/docs?utm_source=github&utm_medium=readme&utm_campaign=sdk-ruby&utm_content=readme_docs) and [shared API reference](API.md) for `fields`, `mode`, `location`, `uule`, `cursor`, caching, billing, and pagination behavior.

---

## Documentation & Support

- **Official Website**: [https://serqo.io](https://serqo.io?utm_source=github&utm_medium=readme&utm_campaign=sdk-ruby&utm_content=readme_intro)
- **Web Documentation**: [https://serqo.io/docs](https://serqo.io/docs?utm_source=github&utm_medium=readme&utm_campaign=sdk-ruby&utm_content=readme_docs)
- **API Reference**: [API.md](API.md)
- **Pricing**: [https://serqo.io/pricing](https://serqo.io/pricing?utm_source=github&utm_medium=readme&utm_campaign=sdk-ruby&utm_content=readme_pricing)
- **Live API Benchmarks**: [https://serqo.io/benchmarks](https://serqo.io/benchmarks?utm_source=github&utm_medium=readme&utm_campaign=sdk-ruby&utm_content=readme_benchmarks)
- **Get API Key (500 one-time credits)**: [https://serqo.io/signin?mode=signup&next=%2Fconsole%2Fkeys](https://serqo.io/signin?mode=signup&next=%2Fconsole%2Fkeys&utm_source=github&utm_medium=readme&utm_campaign=sdk-ruby&utm_content=readme_signup)
- **License**: MIT
