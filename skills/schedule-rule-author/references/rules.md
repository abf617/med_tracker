# Scheduling Rules

## Fixed mode
- Parse each `HH:mm` and create one occurrence per day.
- Apply a +/- grace window around each scheduled time.

## Interval mode
- Start from anchor time.
- Repeat every `intervalHours` until day end.
- Apply grace windows to each occurrence.

