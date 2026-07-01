#!/usr/bin/env bash
# Basic tests for greet.sh
set -uo pipefail

cd "$(dirname "$0")/.."
source greet.sh

failures=0

assert_eq() {
  local expected="$1"
  local actual="$2"
  local description="$3"
  if [[ "$actual" == "$expected" ]]; then
    echo "PASS: ${description}"
  else
    echo "FAIL: ${description} (expected '${expected}', got '${actual}')"
    failures=$((failures + 1))
  fi
}

assert_eq "Hello, World!" "$(greet "World")" "greets a simple name"
assert_eq "Hello, Ana!" "$(greet "Ana")" "greets another name"

if [[ "$failures" -eq 0 ]]; then
  echo "All tests passed."
  exit 0
else
  echo "${failures} test(s) failed."
  exit 1
fi
