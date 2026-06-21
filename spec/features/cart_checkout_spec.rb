require "spec_helper"

RSpec.feature "Cart and checkout", type: :feature do
  let(:product) { ProductPage.new }
  let(:cart) { CartPage.new }

  before { sign_in }

  scenario "adding a product updates the cart badge" do
    product.load(slug: "blue-suede-shoes")
    product.add(quantity: 2)

    expect(product.cart_badge.text).to eq("2")
  end

  scenario "cart shows line items and a subtotal" do
    product.load(slug: "blue-suede-shoes")
    product.add(quantity: 1)
    cart.load

    expect(cart.line_items.size).to eq(1)
    expect(cart).to have_subtotal
    expect(cart.subtotal.text).to match(/\$\d+\.\d{2}/)
    expect(cart).to have_checkout_button
  end

  scenario "removing the last item empties the cart" do
    product.load(slug: "blue-suede-shoes")
    product.add(quantity: 1)
    cart.load
    cart.remove_item("Blue Suede Shoes")

    expect(cart).to have_empty_message
    expect(cart.empty_message.text).to eq("Your cart is empty")
  end
end
