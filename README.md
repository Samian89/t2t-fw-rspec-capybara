# Example Shop — RSpec + Capybara suite

End-to-end and API tests for the Example Shop storefront.

## Setup

```bash
bundle install
```

## Run

```bash
# all specs
bundle exec rspec

# only feature (browser) specs
bundle exec rspec spec/features

# only API request specs
bundle exec rspec spec/requests
```

## Environment

| Variable             | Default                       |
|----------------------|-------------------------------|
| `APP_HOST`           | `https://shop.example.com`    |
| `API_BASE`           | `https://api.example.com`     |
| `TEST_USER_EMAIL`    | `shopper@example.com`         |
| `TEST_USER_PASSWORD` | `s3cret-pass`                 |

Layout:

- `spec/features/**` — Capybara browser scenarios
- `spec/requests/**` — JSON API specs
- `spec/support/**` — helpers, SitePrism page objects, shared examples
