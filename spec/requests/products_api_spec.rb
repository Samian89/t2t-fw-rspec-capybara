require "spec_helper"

RSpec.describe "Products API", type: :request do
  it "lists products with a 200 and a JSON array" do
    status, body = get_json("/v1/products")

    expect(status).to eq(200)
    expect(body).to be_an(Array)
    expect(body.first).to include("id", "name", "price")
  end

  it "fetches a single product by id" do
    status, body = get_json("/v1/products/42")

    expect(status).to eq(200)
    expect(body["id"]).to eq(42)
    expect(body["name"]).to be_a(String)
    expect(body["price"]).to be > 0
  end

  it "returns 404 for an unknown product" do
    expect {
      get_json("/v1/products/999999")
    }.to raise_error(RestClient::NotFound)
  end

  it "creates a cart and returns its id when authenticated" do
    status, body = post_json(
      "/v1/carts",
      { product_id: 42, quantity: 1 },
      headers: { Authorization: "Bearer #{auth_token}" }
    )

    expect(status).to eq(201)
    expect(body).to include("cart_id")
    expect(body["items"].first["product_id"]).to eq(42)
  end
end
