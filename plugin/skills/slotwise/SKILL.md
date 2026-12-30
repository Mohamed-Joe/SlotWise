---
name: slotwise
description: Use when a request about booking, reservations or scheduling spans several topics, or when it is unclear which SlotWise skill applies.
---

# SlotWise

## Route the request

| Need | Skill |
| --- | --- |
| New system or new booking feature | booking-design |
| Industry specifics | sector-blueprints |
| Free slots, hours, capacity | availability-model |
| Slot sold twice, holds, retries | double-booking |
| Cancellation, deposits, waiting list | booking-policies |
| Charging, refunds, payouts | payments |
| Calendars, marketplaces, imports | channel-sync |
| Confirmations and reminders | notifications |
| Personal data, roles, audit | privacy-and-access |
| Languages, currencies, accessibility | localization |
| Time zones, repeating bookings | time-zones |
| Test plan or release check | booking-testing |

## Full system order

Sector, design, availability, time zones, double booking, policies, payments, notifications, channels, privacy, localization, testing. Skip what does not apply and say what was skipped.

## Rules

- State assumptions and open questions.
- Ask before anything that charges money, messages a customer or changes live data.
