require "rest-client"
require "json"

module ApiHelper
  def api_base
    ENV.fetch("API_BASE", "https://api.example.com")
  end

  def auth_token
    @auth_token ||= begin
      resp = RestClient.post(
        "#{api_base}/v1/auth/token",
        { email: ENV.fetch("TEST_USER_EMAIL", "shopper@example.com"),
          password: ENV.fetch("TEST_USER_PASSWORD", "s3cret-pass") }.to_json,
        content_type: :json, accept: :json
      )
      JSON.parse(resp.body).fetch("access_token")
    end
  end

  def get_json(path, headers: {})
    resp = RestClient.get("#{api_base}#{path}",
                          { accept: :json }.merge(headers))
    [resp.code, JSON.parse(resp.body)]
  end

  def post_json(path, payload, headers: {})
    resp = RestClient.post("#{api_base}#{path}", payload.to_json,
                           { content_type: :json, accept: :json }.merge(headers))
    [resp.code, JSON.parse(resp.body)]
  end
end
