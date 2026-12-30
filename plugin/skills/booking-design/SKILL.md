---
name: booking-design
description: Use when designing a new booking, reservation or appointment system, or adding booking to an existing product. Produces the model, lifecycle and rules before any code.
---

# Booking design

## Inputs

Ask only for what is missing and cannot be assumed safely:

- What is booked: a person, a room, an item, a seat, or a place in a group.
- Unit of time: fixed slots, free start and end, or whole nights.
- Capacity per resource, and whether one booking needs several resources.
- Who books, who approves, and whether payment is taken.

State every assumption you make.

## Procedure

1. Name the entities: resource, service, availability rule, exception, booking, hold, customer, payment.
2. Choose the time model. Use half-open intervals, start included and end excluded, so that back-to-back bookings do not collide. For hotels, count nights as dates, not timestamps.
3. Draw the lifecycle. A usual set is held, confirmed, completed, cancelled, expired and no-show. List every allowed transition, who triggers it and what it does to money and availability.
4. Define availability with the availability-model skill.
5. Define how two people are stopped from taking the same slot with the double-booking skill.
6. Define cancellation and change rules with the booking-policies skill.
7. If users or resources can be in different places, apply the time-zones skill.

## Output

Entities with their fields, the state table, the invariants that must always hold, the API operations, and the open questions.

## Before you finish

- Every state has a way out or is final.
- Creating a booking is safe to retry.
- The price and policy in force at booking time are stored on the booking.
