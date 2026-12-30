---
name: channel-sync
description: Use when bookings must sync with calendars, iCalendar feeds, marketplaces, travel agencies, point of sale or an imported old system.
---

# Channel sync

## Rules

- Name one source of truth for availability.
- Store the external identifier and channel on each imported booking, unique together.
- Make every import safe to repeat.
- Feeds that are only polled can be hours late, so they cannot prevent a double booking. Use buffers, smaller allotments or a live API where that matters.
- In iCalendar (RFC 5545), keep the UID stable, handle cancellations and exceptions to repeats, and keep the time zone.

## Output

A table per channel: direction, delay, what wins in a conflict, what a person must resolve, and how failures are noticed.

## Migration

Import into a staging copy, compare counts and future bookings, and agree on the cut-over moment.
