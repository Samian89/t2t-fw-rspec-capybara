# SitePrism page object for a single product detail page.
class ProductPage < SitePrism::Page
  set_url "/products/{slug}"

  element :title, "h1[data-testid='product-title']"
  element :price, "[data-testid='product-price']"
  element :add_to_cart, "button[data-testid='add-to-cart']"
  element :quantity, "input[name='quantity']"
  element :cart_badge, "[data-testid='cart-count']"
  element :out_of_stock, "[data-testid='out-of-stock']"

  def add(quantity: 1)
    self.quantity.set(quantity)
    add_to_cart.click
  end
end
