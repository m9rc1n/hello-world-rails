# hello-world-rails

Minimal Rails fixture repository for xmode Ruby sandbox verification.

## Purpose

This repository gives xmode a predictable Ruby/Rails project for validating sandbox execution, file changes, evidence capture, and Change Request packaging.

## Rails Endpoint

The app exposes a tiny hello endpoint:

```bash
bin/rails routes
```

## xmode Sandbox Command

Run the deterministic sandbox feature implementation:

```bash
ruby scripts/xmode_hello_world.rb "Print Hello World in README"
```

The script records the requested objective in this README, adds a Rails service, adds a test, and prints structured evidence to stdout.

<!-- xmode:hello-world:start -->
## Hello World Feature Flow

**Objective:** Print Hello World in README

**Plan:** xmode cloned this Rails repository into an isolated Ruby sandbox, ran a deterministic agent script, and captured the resulting file changes as evidence.

**Output:** Hello World from Rails sandbox.

**Evidence path:**

1. `README.md` records the requested behavior.
2. `app/services/hello_world_printer.rb` provides the Ruby implementation.
3. `test/services/hello_world_printer_test.rb` documents the expected output.
<!-- xmode:hello-world:end -->
