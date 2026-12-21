# Webhook Receiver (Node.js)

A minimal receiver for AgileBrain webhooks that verifies each delivery's signature. Node 18 or later, no dependencies.

## Run It

```bash
node receiver.mjs
```

In a second terminal, send the sample delivery:

```bash
./test-delivery.sh
```

The test signs the sample with the same placeholder secret, prints `HTTP 204`, and the receiver prints the participant ID and the scores. Use the same path, deployment ID, and secret in both files. A delivery with a missing or wrong signature gets `HTTP 401`.

## Before You Connect It

1. Set `WEBHOOK_PATH` in `receiver.mjs` to a random path.
2. Set `DEPLOYMENT_ID` to the value from onboarding.
3. Set the `AGILEBRAIN_WEBHOOK_SECRET` environment variable to your signing secret. Keep it out of source control.
4. Replace `issuedByYou` with a lookup of the participant IDs your server issued, and `saveScores` with your own storage.
5. Serve the receiver over HTTPS and give AgileBrain its public address, including the path.
