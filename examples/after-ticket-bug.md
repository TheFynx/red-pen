# Invoice PDF export times out for invoices over 900 lines

## Steps to reproduce

1. Log in as a wholesale account, such as `greenline-catering`.
2. Go to **Billing** > **Invoices**.
3. Click **Download PDF** on the October invoice, which has about 1,140 line items.
4. Wait about 30 seconds for the 504. If the download works, try again, because the failure is intermittent.

## Expected

The customer can download the PDF, whatever the invoice size.

## Actual

The gateway returns a 504 Gateway Timeout after 30 seconds. The customer sees "Something went wrong."

From Oct 1 to Oct 7, 61 of 318 export attempts failed (about 19%). The rest of the month is not checked yet. Most failures come from large wholesale accounts:

| Account | Failed | Attempts | Failure rate |
|---|---|---|---|
| `harvest-table-co` | 19 | 22 | 86% |
| `greenline-catering` | 22 | 62 | 35% |

Every failed invoice found so far has over 900 line items.

The log says only `render aborted`, with no line-item count:

```
ERROR billing-docs render aborted invoice=inv_7Q2K request_id=9f1c
  at renderInvoice   (src/render/pdf.ts:211)
  at exportHandler   (src/routes/invoices.ts:88)
```

## Environment

- Production, `eu-west-1`.
- Service `billing-docs`, version `2026.10.2`, commit `b41e09c`.
- The gateway timeout is 30 seconds.
- The version did not change during the failure window, so a deploy regression is unlikely.

## Suspected cause

Not confirmed. Render time probably grows with the number of line items, so large invoices pass the 30 second timeout. The render runs in the request path, not in a background job. Each line item possibly triggers its own layout calculation.

## Workaround

A retry sometimes works.

## Acceptance criteria

- [ ] The October invoice for `greenline-catering` downloads as a PDF with no 504.
- [ ] Every invoice that failed from Oct 1 to Oct 7 downloads as a PDF with no 504.
- [ ] A render that aborts logs the invoice ID and the line-item count.

## Open questions

- How do we measure that production has no more `render aborted` errors?
- Do we move PDF generation to a background job, and do the largest invoices need pagination or streaming? This is later work. The first step is better logs and a faster render.
- Which customers do we notify after the fix ships?

## Risks

- The change can slow down small invoices. Watch the render time metrics after the release.
- A longer gateway timeout hides the problem. It is an option, but not recommended.
