#!/bin/bash

# Turf Booking Frontend - Vercel Deployment Script
# This script helps you deploy to Vercel quickly

echo "🚀 Turf Booking Frontend - Vercel Deployment"
echo "=============================================="
echo ""

# Check if vercel CLI is installed
if ! command -v vercel &> /dev/null; then
    echo "❌ Vercel CLI is not installed."
    echo "📦 Installing Vercel CLI..."
    npm install -g vercel
    if [ $? -ne 0 ]; then
        echo "❌ Failed to install Vercel CLI"
        exit 1
    fi
    echo "✅ Vercel CLI installed successfully!"
    echo ""
fi

# Check if logged in to Vercel
echo "🔐 Checking Vercel authentication..."
if ! vercel whoami &> /dev/null; then
    echo "❌ Not logged in to Vercel"
    echo "🔑 Please login to Vercel..."
    vercel login
    if [ $? -ne 0 ]; then
        echo "❌ Failed to login to Vercel"
        exit 1
    fi
fi

echo "✅ Logged in to Vercel"
echo ""

# Run build to check for errors
echo "🔨 Building project..."
pnpm run build

if [ $? -ne 0 ]; then
    echo "❌ Build failed! Please fix errors before deploying."
    exit 1
fi

echo "✅ Build successful!"
echo ""

# Ask deployment type
echo "📦 Choose deployment type:"
echo "  1) Preview (development)"
echo "  2) Production"
echo ""
read -p "Enter choice (1 or 2): " choice

case $choice in
    1)
        echo "🚀 Deploying to preview..."
        vercel
        ;;
    2)
        echo "🚀 Deploying to production..."
        vercel --prod
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Deployment successful! 🎉"
    echo ""
    echo "📝 Next steps:"
    echo "  1. Test your deployment"
    echo "  2. Check Vercel dashboard for URL"
    echo "  3. Update backend CORS with your Vercel URL"
    echo "  4. Monitor logs for any issues"
else
    echo ""
    echo "❌ Deployment failed!"
    echo "Check the logs above for errors."
    exit 1
fi
