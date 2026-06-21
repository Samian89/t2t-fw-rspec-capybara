require "spec_helper"

RSpec.feature "Authentication", type: :feature do
  scenario "a registered user signs in successfully" do
    visit "/login"
    within("form#login-form") do
      fill_in "Email", with: ENV.fetch("TEST_USER_EMAIL", "shopper@example.com")
      fill_in "Password", with: ENV.fetch("TEST_USER_PASSWORD", "s3cret-pass")
      click_button "Sign in"
    end

    expect(page).to have_css("[data-testid='user-menu']")
    expect(page).to have_content("Welcome back")
  end

  scenario "sign in fails with invalid credentials" do
    visit "/login"
    within("form#login-form") do
      fill_in "Email", with: "shopper@example.com"
      fill_in "Password", with: "wrong-password"
      click_button "Sign in"
    end

    expect(page).to have_css("[role='alert']")
    expect(page).to have_content("Invalid email or password")
    expect(page).to have_current_path("/login", ignore_query: true)
  end

  scenario "a signed-in user logs out" do
    sign_in
    sign_out
    expect(page).to have_link("Sign in")
  end

  it_behaves_like "a protected page", "/account/orders"
end
