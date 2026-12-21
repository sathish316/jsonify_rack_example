# frozen_string_literal: true

require "minitest/autorun"
require "rack/test"
require "webmock/minitest"
require "json"
require "rack/lint"

MENU_URL = "http://www.dominos.co.in/menuDetails_ajx.php?catgId=1"
MENU_HTML = <<~HTML
  <html><body>
    <div class="menu_lft">
      <ul>
        <li><a href="#">margherita</a><input type="hidden" value="http://example.com/margherita.png"></li>
        <li><a href="#">farmhouse</a><input type="hidden" value="http://example.com/farmhouse.png"></li>
      </ul>
    </div>
  </body></html>
HTML

require_relative "../jsonify_example"

class JsonifyExampleAppTest < Minitest::Test
  include Rack::Test::Methods

  def app
    Rack::Lint.new(JsonifyExampleApp)
  end

  def setup
    stub_request(:get, MENU_URL).to_return(status: 200, body: MENU_HTML, headers: { "Cache-Control" => "max-age=60" })
    Pizza.doc = nil
    Pizza.instance_variable_set(:@http_response, nil)
  end

  def test_root_shows_usage
    get "/"
    assert_equal 200, last_response.status
    assert_includes last_response.body, "/pizzas"
  end

  def test_lists_all_pizzas
    get "/pizzas", {}, "REQUEST_PATH" => "/pizzas"
    assert_equal 200, last_response.status
    assert_equal "application/json", last_response.content_type
    assert_equal %w[margherita farmhouse], JSON.parse(last_response.body).map { |p| p["name"] }
  end

  def test_finds_one_pizza
    get "/pizzas/margherita", {}, "REQUEST_PATH" => "/pizzas/margherita"
    assert_equal 200, last_response.status
    pizza = JSON.parse(last_response.body)
    assert_equal "margherita", pizza["name"]
    assert_equal "http://example.com/margherita.png", pizza["image_url"]
  end
end
