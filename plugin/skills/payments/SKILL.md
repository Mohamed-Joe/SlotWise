---
name: payments
description: Use when bookings involve deposits, full or later payment, refunds, no-show fees, currencies, taxes, payment webhooks or marketplace payouts.
---

# Payments

## Rules

- Never store card numbers. Use the payment provider's hosted fields or pages.
- Keep money as whole numbers in the currency's smallest unit, with the currency code. The number of decimals differs between currencies.
- Booking status and payment status are separate fields.
- Verify the signature of every payment notification, handle repeats once, and reconcile with the provider on a schedule.
- Record each charge and refund as a new ledger line. Do not overwrite amounts.

## Procedure

Choose the timing (deposit, full, card on file, pay at venue), then define partial refunds, failed later charges, disputes, tax on the receipt, and payouts when a platform holds money for others.

## Output

A money flow per scenario with states, amounts and failure handling.

## Before you finish

Flag points that depend on local tax, payment licensing or consumer law.
