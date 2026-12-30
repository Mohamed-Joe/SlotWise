---
name: booking-testing
description: Use when writing a test plan for a booking system or checking whether it is ready to release.
---

# Booking testing

## Cover

- Many requests for the last slot at the same time.
- Back-to-back and overlapping bookings, buffers, midnight, daylight saving changes.
- Every allowed and forbidden state change.
- Payment succeeds late, fails, repeats or is disputed.
- A customer trying to open or change another customer's booking.
- Channel import repeated, delayed or conflicting.

## Release check

Backups restore, stuck holds expire, failed messages and notifications are visible, and staff can fix a wrong booking with a recorded action.

## Before you finish

Report each case as passed, failed or not run. Never report a case as passed without having run it.
