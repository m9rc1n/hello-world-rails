#!/usr/bin/env ruby

require "fileutils"

ROOT = File.expand_path("..", __dir__)
OBJECTIVE = ARGV.join(" ").strip
OBJECTIVE_TEXT = OBJECTIVE.empty? ? "Print Hello World in README" : OBJECTIVE

README_PATH = File.join(ROOT, "README.md")
SERVICE_PATH = File.join(ROOT, "app/services/hello_world_printer.rb")
TEST_PATH = File.join(ROOT, "test/services/hello_world_printer_test.rb")

def upsert_between_markers(content, start_marker, end_marker, replacement)
  pattern = /#{Regexp.escape(start_marker)}.*?#{Regexp.escape(end_marker)}/m
  return content.sub(pattern, replacement) if content.match?(pattern)

  "#{content.rstrip}\n\n#{replacement}\n"
end

FileUtils.mkdir_p(File.dirname(SERVICE_PATH))
FileUtils.mkdir_p(File.dirname(TEST_PATH))

readme = File.read(README_PATH)
feature_block = <<~MARKDOWN.rstrip
  <!-- xmode:hello-world:start -->
  ## Hello World Feature Flow

  **Objective:** #{OBJECTIVE_TEXT}

  **Plan:** xmode cloned this Rails repository into an isolated Ruby sandbox, ran a deterministic agent script, and captured the resulting file changes as evidence.

  **Output:** Hello World from Rails sandbox.

  **Evidence path:**

  1. `README.md` records the requested behavior.
  2. `app/services/hello_world_printer.rb` provides the Ruby implementation.
  3. `test/services/hello_world_printer_test.rb` documents the expected output.
  <!-- xmode:hello-world:end -->
MARKDOWN

File.write(README_PATH, upsert_between_markers(readme, "<!-- xmode:hello-world:start -->", "<!-- xmode:hello-world:end -->", feature_block))

File.write(SERVICE_PATH, <<~RUBY)
  class HelloWorldPrinter
    def self.call
      "Hello World from Rails sandbox"
    end
  end
RUBY

File.write(TEST_PATH, <<~RUBY)
  require "test_helper"

  class HelloWorldPrinterTest < ActiveSupport::TestCase
    test "prints hello world from the sandbox feature" do
      assert_equal "Hello World from Rails sandbox", HelloWorldPrinter.call
    end
  end
RUBY

puts "Objective: #{OBJECTIVE_TEXT}"
puts "Plan: README documentation -> Rails service -> Rails test"
puts "Information flow: objective captured, implementation generated, evidence written"
puts "Hello World from Rails sandbox"
puts "Evidence: README.md, app/services/hello_world_printer.rb, test/services/hello_world_printer_test.rb"

