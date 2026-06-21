# Shared example reused across pages that require an authenticated session.
RSpec.shared_examples "a protected page" do |path|
  it "redirects an anonymous visitor to the login page" do
    visit path
    expect(page).to have_current_path("/login", ignore_query: true)
    expect(page).to have_content("Please sign in to continue")
  end
end
