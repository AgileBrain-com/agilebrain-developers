# Webhook Events

AgileBrain turns on the webhook for your organization during onboarding. The AgileBrain Hub then posts each session event to your server as JSON and signs every delivery so you can confirm it came from AgileBrain.

## Events

| Event | When it fires |
|---|---|
| `session.created` | A session starts. It carries no scores. |
| `session.completed` | The session is scored. |

## Example

```http
POST https://your-server.example.com/agilebrain/<unguessable-path>
Content-Type: application/json
X-AgileBrain-Signature: t=1768487400,v1=<hex signature>

{
  "event": "session.completed",
  "sentAt": "2026-01-15T14:30:00.000Z",
  "session": {
    "customId": "3f6c1e2a-9b7d-4c1e-8a52-0d4f7b9e6a10",
    "status": "COMPLETED",
    "deploymentId": "REPLACE-WITH-DEPLOYMENT-ID",
    "needScores": {
      "exampleScore": 0.61,
      "anotherScore": 0.48
    }
  }
}
```

| Field | Type | Description |
|---|---|---|
| `event` | string | `session.created` or `session.completed` |
| `sentAt` | string | Delivery time, ISO 8601 UTC |
| `session.customId` | string | The participant ID you passed as `?sessionId=` |
| `session.status` | string | `COMPLETED` on `session.completed` |
| `session.deploymentId` | string | The exercise the session belongs to |
| `session.needScores` | object | Score name to number. Null on `session.created`. |

Payloads can include more fields than shown, such as participant details your exercise collects. Ignore fields you do not use.

## Handling Deliveries

- One webhook receives events for every exercise in your organization. Filter on `event` and `session.deploymentId`.
- Keep your receiver available and respond with any 2xx status within 10 seconds. Store the payload and process it after you respond.
- Verify the signature on every delivery before you trust it. See [Verifying Signatures](#verifying-signatures).
- Keep your webhook path secret and accept only participant IDs your server issued.

## Verifying Signatures

Every delivery carries an `X-AgileBrain-Signature` header:

```
X-AgileBrain-Signature: t=<unix seconds>,v1=<hex signature>
```

`v1` is the HMAC-SHA256 of `<t>.<raw request body>`, keyed with your organization's signing secret. The secret starts with `whsec_`. AgileBrain gives it to you during onboarding, and an organization admin can reveal or rotate it in the Hub under Configuration, then Webhook Configuration.

To verify a delivery:

1. Read the raw request body exactly as received. Do not parse and re-serialize the JSON first.
2. Split the header into `t` and `v1`.
3. Compute HMAC-SHA256 over `t`, a period, and the raw body, using your secret, and hex-encode it.
4. Compare it with `v1` in constant time.
5. Reject the delivery if the signatures differ or if `t` is more than 5 minutes from your server's clock.

```js
import { createHmac, timingSafeEqual } from 'node:crypto';

function verify(rawBody, header, secret) {
  const m = /^t=(\d+),v1=([0-9a-f]{64})$/.exec(header ?? '');
  if (!m) return false;
  const [, t, v1] = m;
  if (Math.abs(Date.now() / 1000 - Number(t)) > 300) return false;
  const expected = createHmac('sha256', secret).update(`${t}.${rawBody}`).digest('hex');
  return timingSafeEqual(Buffer.from(v1), Buffer.from(expected));
}
```

Rotating the secret in the Hub takes effect immediately, so update your receiver at the same time. Respond with `401` to deliveries that fail verification and do not process them.

## Scores

`needScores` maps each score name to a number. Treat the keys as opaque and do not assume a fixed list. Score definitions come with onboarding.
