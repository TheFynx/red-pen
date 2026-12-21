# Retry failed partner webhooks with backoff

## Problem

`notify-service` sends each order status webhook once. If the partner endpoint fails, the event is lost, and the partner must poll the API. About 3% of 4,000 daily events fail on the first attempt. The partner success team re-sends about 120 events a day by hand.

## Outcome

Failed webhooks retry automatically with exponential backoff. Events that still fail after the last retry are kept, not lost.

## Acceptance criteria

- [ ] A webhook that gets a 5xx response or a timeout retries with exponential backoff.
- [ ] Every attempt sends the same event ID, so partners can drop duplicates.
- [ ] After the last attempt fails, the event is stored where the team can find it.
- [ ] A metric counts attempts by partner and status code.
- [ ] The partner webhook docs describe the retry behavior and the event ID.

## Open questions

- What is the final retry schedule? The proposal is 30 seconds, 2 minutes, 10 minutes, 1 hour, and 6 hours. The team can tune it after launch.
- Do 4xx responses retry? The proposal is no, because retrying a bad request does not help. Confirm with the partners at the next sync.
- Where do events go after the last attempt: an outbox or a dead-letter queue? If it is the queue, how long does it keep them?
- How does the service handle events that arrive out of order?

## Technical note

Use the standard backoff library that auth already uses.

## Out of scope

- The Kafka outbox. It is a bigger project.
- Signed webhooks. They are tracked separately.
