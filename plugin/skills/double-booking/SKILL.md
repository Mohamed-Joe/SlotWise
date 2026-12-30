---
name: double-booking
description: Use when reviewing or fixing booking code for double bookings, overselling, race conditions, holds, retries or late payment notifications.
---

# Double booking

Checking that a slot is free and then inserting is not safe. Two requests can both pass the check. The database must enforce the rule.

## Overlap test

Two half-open intervals overlap when each one starts before the other ends.

## Choose a guard

PostgreSQL, one booking per resource at a time. It needs the btree_gist extension.

```sql
ALTER TABLE booking ADD CONSTRAINT booking_no_overlap
  EXCLUDE USING gist (
    resource_id WITH =,
    tstzrange(starts_at, ends_at, '[)') WITH &&
  ) WHERE (status IN ('held', 'confirmed'));
```

Other databases, or capacity above one: in one transaction, lock the resource row for update, count what overlaps, then insert.

Fixed slots: keep a row per resource and slot with a counter, and update it only while it is below capacity.

## Holds

Give each hold an expiry time. The constraint above cannot read the clock, so mark expired holds inside the booking transaction before inserting, and also in a cleanup job.

## Retries and payments

- Accept an idempotency key on create and store it with a unique constraint.
- Handle a repeated payment notification once.
- If payment arrives after the hold expired, try to take the slot again. If it is gone, refund and tell the customer.

## Review output

For each finding: the place in the code, the two requests that collide step by step, the fix, and a test that fires both at once.

## Before you finish

Do not report code as safe unless the guard is enforced by a constraint or a lock. Say which paths you did not read.
