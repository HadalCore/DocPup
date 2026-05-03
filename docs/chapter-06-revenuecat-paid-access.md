# Chapter 6: RevenueCat Paid Access

This app is paid-only.

There is no permanent free tier.

Access model:
- 3-day free trial
- Monthly subscription
- Yearly subscription
- Subscription required after trial

RevenueCat is the source of truth for subscription access.

The app should use one premium entitlement.

Suggested entitlement:
premium

Offerings:
- Monthly plan
- Yearly plan

The user should see the paywall:
- After onboarding, before entering the main app

Alternative:
- Let user create one local pet profile during onboarding, then show paywall before saving/syncing. This may improve conversion later, but MVP should keep it simple.

App access rules:
- If premium entitlement is active, show app.
- If trial is active, show app.
- If subscription expired, show paywall.
- If RevenueCat fails to load, show safe error state and retry.

Do not create free-tier restrictions.
Do not hardcode premium manually.
Do not bypass RevenueCat for access.
