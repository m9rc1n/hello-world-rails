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

