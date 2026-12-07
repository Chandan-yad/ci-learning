#!/bin/bash

set -euo pipefail

trap 'echo "CI Pipeline Failed at line $LINENO"' ERR

echo "========== CI PIPELINE STARTED =========="

echo "Stage 1: Installing dependencies"
npm ci

echo "Stage 2: Checking code quality"
npm run lint

echo "Stage 3: Running automated tests"
./scripts/test.sh

echo "Stage 4: Building application"
./scripts/build.sh

echo "Stage 5: Generating artifact"
mkdir -p artifacts

VERSION=$(node -p "require('./package.json').version")

TIMESTAMP=$(date +%Y%m%d-%H%M%S)

zip -r "artifacts/build-${VERSION}-${TIMESTAMP}.zip" dist/

echo "========== CI PIPELINE SUCCESSFUL =========="