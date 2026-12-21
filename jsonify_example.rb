require 'rack'
require './models/pizza'
require 'scrapify'

# Rack 3 requires lowercase response header names. Jsonify in scrapify 0.0.9
# still returns "Content-Type", so lowercase its headers until scrapify does.
class LowercaseHeaders
  def initialize(app)
    @app = app
  end

  def call(env)
    status, headers, body = @app.call(env)
    [status, headers.transform_keys(&:downcase), body]
  end
end

JsonifyExampleApp = Rack::Builder.new do
  use Rack::CommonLogger
  run Proc.new {|env| [200, {"content-type" => "text/html"}, ["For Jsonify usage exampple: Go to /pizzas or /pizzas/margherita"]]}

  map '/pizzas' do
    use LowercaseHeaders
    run Jsonify.new('/pizzas', ::Pizza)
  end
end
