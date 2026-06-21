require "capybara/rspec"
require "selenium-webdriver"
require "site_prism"
require "faker"

# Load all support files (helpers, page objects, shared contexts)
Dir[File.join(__dir__, "support", "**", "*.rb")].sort.each { |f| require f }

Capybara.app_host = ENV.fetch("APP_HOST", "https://shop.example.com")
Capybara.default_max_wait_time = 10
Capybara.default_driver = :selenium_chrome_headless
Capybara.javascript_driver = :selenium_chrome_headless

Capybara.register_driver :selenium_chrome_headless do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.add_argument("--headless=new")
  options.add_argument("--no-sandbox")
  options.add_argument("--disable-gpu")
  options.add_argument("--window-size=1280,800")
  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end

  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end

  config.shared_context_metadata_behavior = :apply_to_host_groups
  config.order = :random
  Kernel.srand config.seed

  config.include AuthHelper, type: :feature
  config.include ApiHelper, type: :request
end
