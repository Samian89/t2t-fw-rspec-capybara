require "spec_helper"

RSpec.feature "Product browsing", type: :feature do
  let(:product) { ProductPage.new }

  scenario "viewing a product shows its title and price" do
    product.load(slug: "blue-suede-shoes")

    expect(product).to have_title
    expect(product.title.text).to eq("Blue Suede Shoes")
    expect(product.price.text).to match(/\$\d+\.\d{2}/)
    expect(product).to have_add_to_cart
  end

  scenario "searching filters the catalog" do
    visit "/products"
    fill_in "search", with: "shoes"
    click_button "Search"

    expect(page).to have_css("[data-testid='product-card']", minimum: 1)
    page.all("[data-testid='product-card'] h2").each do |card|
      expect(card.text.downcase).to include("shoes")
    end
  end

  scenario "an out-of-stock product cannot be added to the cart" do
    product.load(slug: "sold-out-widget")

    expect(product).to have_out_of_stock
    expect(product.out_of_stock.text).to eq("Out of stock")
    expect(product.add_to_cart[:disabled]).to be_truthy
  end
end
