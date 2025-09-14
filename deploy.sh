#!/bin/bash

echo "🚀 Deploying Context Keeper Pro to Vercel..."
echo ""

# Check if vercel CLI is installed
if ! command -v vercel &> /dev/null; then
    echo "❌ Vercel CLI not found. Installing..."
    npm install -g vercel
fi

# Check if user is logged in to Vercel
echo "🔐 Checking Vercel login status..."
if ! vercel whoami &> /dev/null; then
    echo "🔑 Please login to Vercel..."
    vercel login
fi

# Run build check locally first
echo "🔨 Running local build check..."
npm run build

if [ $? -eq 0 ]; then
    echo "✅ Build successful!"
    echo ""
    echo "🌐 Deploying to Vercel production..."
    echo ""
    echo "⚠️  REMEMBER TO:"
    echo "   1. Set environment variables in Vercel dashboard"
    echo "   2. Configure Stripe webhook after deployment"
    echo "   3. Test payment flow"
    echo ""

    # Deploy to production
    vercel --prod

    echo ""
    echo "✅ Deployment complete!"
    echo ""
    echo "📋 Next steps:"
    echo "1. Go to your Vercel dashboard to get your deployed URL"
    echo "2. Configure Stripe webhook: https://dashboard.stripe.com/webhooks"
    echo "3. Add webhook endpoint: https://your-domain.vercel.app/api/stripe/webhook"
    echo "4. Test the payment flow"
    echo ""
    echo "🎉 Context Keeper Pro is live!"

else
    echo "❌ Build failed. Please fix errors before deploying."
    exit 1
fi