---
name: availability-model
description: Use when working out free slots, opening hours, shifts, breaks, holidays, buffers or capacity for anything that can be booked.
---

# Availability model

## Procedure

1. Start from recurring rules: weekday, local start, local end, valid from, valid to, time zone name.
2. Apply dated exceptions on top: closures, holidays, extra hours. An exception wins over a rule.
3. Subtract bookings and unexpired holds.
4. Apply buffers before and after, minimum notice and maximum advance.
5. Cut what remains into slots. State the slot step separately from the service duration.
6. For group capacity, subtract the sum of party sizes instead of removing the whole interval.
7. When one booking needs several resources, intersect their free time.

Compute slots on request. Store them only when measurement shows that it is needed, and then say how they are rebuilt after a rule changes.

## Output

The rule and exception tables, the order of calculation, and worked examples with real times.

## Before you finish

Test these cases: a booking that ends when another starts, a shift that crosses midnight, a buffer that reaches past closing, a closure added over existing bookings, and capacity filled exactly.
