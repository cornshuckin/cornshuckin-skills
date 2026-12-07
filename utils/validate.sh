#!/usr/bin/env bash
set -euo pipefail

claude plugin validate --strict .

for plugin in src/*/; do
  claude plugin validate --strict "$plugin"
done
