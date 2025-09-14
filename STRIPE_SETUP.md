# Stripe Integration Setup

## Environment Variables

Update your `.env.local` file with your actual Stripe credentials:

```env
# Get these from your Stripe Dashboard
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_your_actual_publishable_key
STRIPE_SECRET_KEY=sk_test_your_actual_secret_key
STRIPE_WEBHOOK_SECRET=whsec_your_actual_webhook_secret
```

## Stripe Dashboard Setup

1. **Create a Stripe Account**: Go to https://dashboard.stripe.com/register
2. **Get API Keys**:
   - Navigate to Developers > API keys
   - Copy your publishable key (starts with `pk_test_`)
   - Copy your secret key (starts with `sk_test_`)

3. **Set up Webhooks**:
   - Go to Developers > Webhooks
   - Click "Add endpoint"
   - Endpoint URL: `https://your-domain.com/api/stripe/webhook`
   - Events to listen for:
     - `checkout.session.completed`
     - `payment_intent.payment_failed`
   - Copy the webhook signing secret (starts with `whsec_`)

## Testing Payments

Use Stripe's test card numbers:

- **Success**: 4242424242424242 (Visa)
- **Declined**: 4000000000000002
- **Requires authentication**: 4000002500003155

## Webhook Testing (Development)

1. Install Stripe CLI: https://stripe.com/docs/stripe-cli
2. Login: `stripe login`
3. Forward events: `stripe listen --forward-to localhost:3000/api/stripe/webhook`
4. Use the webhook secret from the CLI output

## Production Deployment

1. Update environment variables with live keys (`pk_live_` and `sk_live_`)
2. Configure webhook endpoint with your production URL
3. Test with real payment methods
4. Monitor payments in Stripe Dashboard

## Payment Flow

1. User clicks "Upgrade" button
2. Creates Stripe checkout session via `/api/stripe/checkout`
3. Redirects to Stripe hosted checkout page
4. After payment, redirects to `/success?session_id={SESSION_ID}`
5. Success page verifies payment and upgrades user
6. Webhook confirms payment server-side

## Error Handling

- Failed payments redirect to cancel URL
- Invalid sessions show error messages
- Webhook failures are logged to console
- User upgrade failures are handled gracefully

## Security Notes

- Webhook signature verification prevents tampering
- User metadata is passed through Stripe session
- Payment verification happens on both client and server
- API keys are properly scoped (publishable vs secret)