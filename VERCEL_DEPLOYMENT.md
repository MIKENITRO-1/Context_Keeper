# Deploy Context Keeper Pro to Vercel

## 🚀 Quick Deployment Steps

### 1. Install Vercel CLI
```bash
npm i -g vercel
```

### 2. Login to Vercel
```bash
vercel login
```

### 3. Deploy from this directory
```bash
vercel --prod
```

## 🔧 Environment Variables Setup

### In Vercel Dashboard:
1. Go to your project settings
2. Navigate to "Environment Variables"
3. Add these variables:

```env
# Stripe Configuration (Production)
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=your_stripe_publishable_key_here

STRIPE_SECRET_KEY=your_stripe_secret_key_here

STRIPE_WEBHOOK_SECRET=whsec_your_webhook_secret_here
```

### 4. Set Environment for: `Production`, `Preview`, and `Development`

## 🌐 After Deployment

### 1. Get Your Domain
After deployment, Vercel will provide a URL like:
- `https://context-keeper-pro.vercel.app`
- Or your custom domain

### 2. Configure Stripe Webhooks
1. Go to [Stripe Dashboard > Webhooks](https://dashboard.stripe.com/webhooks)
2. Add endpoint: `https://your-vercel-domain.vercel.app/api/stripe/webhook`
3. Select events:
   - `checkout.session.completed`
   - `payment_intent.payment_failed`
4. Copy webhook secret and update in Vercel environment variables

### 3. Test Your Deployment
1. Visit your deployed site
2. Create an account
3. Try the upgrade flow (use test cards first!)
4. Verify webhook receives events

## 🔒 Security Checklist

- ✅ `.env.local` is in `.gitignore`
- ✅ Environment variables set in Vercel dashboard
- ✅ Webhook endpoint secured with signature verification
- ✅ CORS headers configured for Stripe
- ✅ Live keys properly configured

## 📊 Production Monitoring

### Check these after deployment:
- [ ] Payment flow works end-to-end
- [ ] Webhooks receive events successfully
- [ ] User upgrades happen automatically
- [ ] Error pages display correctly
- [ ] All API endpoints respond properly

## 🔄 Continuous Deployment

Once connected to your Git repository:
1. Push changes to main branch
2. Vercel automatically deploys
3. Environment variables persist
4. Zero downtime deployments

## 🛠️ Custom Domain (Optional)

1. In Vercel dashboard, go to "Domains"
2. Add your custom domain
3. Configure DNS as instructed
4. Update Stripe webhooks to use custom domain
5. SSL automatically handled by Vercel

## 🚨 Important Notes

- **Webhook Secret**: Must be configured after first deployment
- **Domain Changes**: Update webhook URLs in Stripe
- **Environment**: Use Production environment for live keys
- **Testing**: Test with Stripe test mode first
- **Monitoring**: Check Vercel function logs for errors

## 📞 Troubleshooting

### Common Issues:
- **Build Errors**: Check TypeScript errors locally first
- **Environment Variables**: Ensure all required vars are set
- **Webhook Failures**: Verify endpoint URL and secret
- **Payment Failures**: Check Stripe dashboard logs

### Debug Steps:
1. Check Vercel function logs
2. Verify environment variables
3. Test webhook endpoint manually
4. Check Stripe dashboard events