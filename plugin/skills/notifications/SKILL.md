---
name: notifications
description: Use when designing booking confirmations, reminders, change notices, waiting list offers or follow-ups by email, SMS, chat apps or push.
---

# Notifications

## Rules

- Queue a message in the same transaction as the booking change, and send it afterwards.
- Give each message a key so it is sent once.
- Cancel or move reminders when the booking changes.
- Keep service messages apart from marketing, which needs consent and a way to stop.
- Respect quiet hours in the recipient's time zone.

## Output

A table of event, recipient, channel, timing and text, with date, time, zone, place, price and how to change or cancel.
