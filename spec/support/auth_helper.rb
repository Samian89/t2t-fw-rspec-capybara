module AuthHelper
  # Logs a user in through the UI and waits for the dashboard to render.
  def sign_in(email: ENV.fetch("TEST_USER_EMAIL", "shopper@example.com"),
              password: ENV.fetch("TEST_USER_PASSWORD", "s3cret-pass"))
    visit "/login"
    within("form#login-form") do
      fill_in "Email", with: email
      fill_in "Password", with: password
      click_button "Sign in"
    end
    expect(page).to have_css("[data-testid='user-menu']", wait: 10)
  end

  def sign_out
    find("[data-testid='user-menu']").click
    click_link "Log out"
    expect(page).to have_current_path("/login", ignore_query: true)
  end
end
