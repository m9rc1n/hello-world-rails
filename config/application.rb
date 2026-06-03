require "rails"
require "action_controller/railtie"

module HelloWorldRails
  class Application < Rails::Application
    config.load_defaults 8.0
    config.eager_load = false
  end
end

