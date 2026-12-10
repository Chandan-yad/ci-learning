#!/bin/bash

set -euo pipefail

echo "Running unit tests..."
npm test

echo "Generating coverage report..."
npx vitest run --coverage

echo "Testing completed successfully!"