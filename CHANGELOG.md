# Changelog

## 1.2.0 - 2026-12-21

- Webhook deliveries are signed. Added Verifying Signatures to the webhook guide: the `X-AgileBrain-Signature` header, the HMAC-SHA256 scheme, and a Node.js check.
- The example receiver verifies signatures and rejects unsigned or stale deliveries with `401`. The test delivery script signs its sample.
- Onboarding now includes each organization's signing secret.

## 1.1.0 - 2026-10-22

- Added Before You Connect: what your team builds, what AgileBrain provides, what to send us, and a checklist.
- Added a Start With a Link section to the README and embed guide.

## 1.0.0 - 2026-10-08

- Embed options: direct link, embedded frame, and pop-up window.
- Webhook events: `session.created` and `session.completed`.
- Node.js webhook receiver and local test delivery.
