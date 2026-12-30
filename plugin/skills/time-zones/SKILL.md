---
name: time-zones
description: Use when bookings involve time zones, daylight saving time, recurring appointments, calendar display or reminder times.
---

# Time zones

## Rules

- A booking that already has a date is an instant: store it in UTC, and keep the venue's IANA zone name beside it.
- A repeating rule such as every Monday at nine is local time plus zone name. Do not convert it to UTC in advance.
- Store zone names, never a fixed offset.
- Show the venue's time first, and the viewer's time as well when they differ, each labelled.

## Daylight saving time

A local time can be missing on one day and happen twice on another. Decide what the system does in each case and write it down.

Future local appointments can move when a government changes its rules. Keep the local time so they can be recalculated.

## Before you finish

Test a booking on both change days of one zone, a viewer on a different date from the venue, a reminder sent 24 hours before across a change, and a stay that spans a change.
