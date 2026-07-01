#!/usr/bin/env bash
# Prints a friendly greeting for the given name.
greet() {
  local name="$1"
  echo "Hello, ${name}!"
}
