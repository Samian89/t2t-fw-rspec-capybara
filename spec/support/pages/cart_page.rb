# SitePrism page object for the shopping cart.
class CartPage < SitePrism::Page
  set_url "/cart"

  elements :line_items, "[data-testid='cart-line-item']"
  element :subtotal, "[data-testid='cart-subtotal']"
  element :checkout_button, "button[data-testid='checkout']"
  element :empty_message, "[data-testid='empty-cart']"

  def remove_item(name)
    line_items.find { |li| li.text.include?(name) }
              .find("button[aria-label='Remove']").click
  end
end
