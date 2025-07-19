#!/bin/bash

# Carbon Footprint API Deployment Script for Fly.io
set -e

echo "🚀 Starting deployment to Fly.io..."

# Check if flyctl is available
if ! command -v flyctl &> /dev/null; then
    echo "❌ flyctl not found. Please install it first:"
    echo "curl -L https://fly.io/install.sh | sh"
    exit 1
fi

# Check if user is logged in
if ! flyctl auth whoami &> /dev/null; then
    echo "🔐 Please log in to Fly.io:"
    flyctl auth login
fi

echo "📦 Deploying Rails API backend..."

# Create PostgreSQL database if it doesn't exist
echo "🗄️  Setting up PostgreSQL database..."
flyctl postgres create carbon-footprint-db --region sjc --initial-cluster-size 1 --vm-size shared-cpu-1x --volume-size 1 || echo "Database might already exist"

# Attach database to the app
echo "🔗 Attaching database to app..."
flyctl postgres attach carbon-footprint-db --app carbon-footprint-api || echo "Database might already be attached"

# Deploy the Rails API
echo "🚀 Deploying Rails API..."
flyctl deploy --app carbon-footprint-api

# Wait for the API to be ready
echo "⏳ Waiting for API to be ready..."
sleep 30

# Run database migrations
echo "🗄️  Running database migrations..."
flyctl ssh console --app carbon-footprint-api -C "bundle exec rake db:migrate"

# Seed the database
echo "🌱 Seeding database..."
flyctl ssh console --app carbon-footprint-api -C "bundle exec rake db:seed"

echo "📱 Deploying React frontend..."

# Deploy the React frontend
echo "🚀 Deploying React frontend..."
cd frontend
flyctl deploy --app carbon-footprint-frontend

echo "✅ Deployment completed!"
echo ""
echo "🌐 Your apps are now live at:"
echo "   API: https://carbon-footprint-api.fly.dev"
echo "   Frontend: https://carbon-footprint-frontend.fly.dev"
echo ""
echo "🔍 You can check the status with:"
echo "   flyctl status --app carbon-footprint-api"
echo "   flyctl status --app carbon-footprint-frontend" 