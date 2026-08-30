#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing dependencies..."
bundle install

echo "==> Setting up database..."
ruby bin/rails db:prepare

echo "==> Seeding demo data..."
ruby bin/rails db:seed

echo ""
echo "Setup complete. Start the server with:"
echo "  ruby bin/rails server -b 0.0.0.0 -p 3000"
echo ""
