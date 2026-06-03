require "test_helper"

class HelloWorldPrinterTest < ActiveSupport::TestCase
  test "prints hello world from the sandbox feature" do
    assert_equal "Hello World from Rails sandbox", HelloWorldPrinter.call
  end
end
