# Before You Connect

What your team builds, what AgileBrain provides, and what to send us so onboarding is one step.

## Start With a Link

You can run a pilot before you write any code. Put your exercise link, with a new participant ID on each link, in a to-do item, a message, or a page in your product. Add the webhook when you want scores on your own server.

## What Your Team Builds

| Item | Details |
|---|---|
| Participant IDs | Generate a new random ID, such as a UUID, for each participant and exercise. Store the mapping to the participant on your server. See [`embed.md`](embed.md). |
| Exercise entry point | A direct link, an embedded frame, or a pop-up. See [`embed.md`](embed.md). |
| Webhook receiver | A public HTTPS endpoint on a secret path that responds with any 2xx status. See [`webhooks.md`](webhooks.md) and the [Node.js example](../examples/webhook-receiver-node/). |
| Score storage | Save `needScores` against the participant ID you issued. Treat score names as opaque keys. |

You can build and test all of this now. The quickstart sends a sample delivery to your receiver on your own machine.

## What AgileBrain Provides at Onboarding

- Your exercise link and deployment ID
- Webhook setup for your organization and its signing secret
- Return URL setup, so participants land back in your product when they finish
- Score definitions

## What to Send AgileBrain

- The public HTTPS address of your webhook receiver, including its path
- The return URL participants should land on when they finish
- A technical contact for your team

## Checklist

- [ ] Participant IDs are random, issued by your server, and never an email address, a name, or a sequential ID
- [ ] Your receiver ignores deliveries for other deployment IDs and participant IDs you did not issue
- [ ] Your receiver responds first and processes the payload after
- [ ] The quickstart test delivery prints `HTTP 204`

When these are done, [request access](https://agilebrain.com/developers/#access).
