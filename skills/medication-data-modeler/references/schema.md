# Schema Reference

## Entities
- Medication: medicine, dosage_text, instructions, start_date, end_date, is_active
- ScheduleRule: mode, times_of_day, interval_hours, anchor_time, grace_minutes
- DoseLog: medication_id, scheduled_at, taken_at, status, note

## Rules
- Use ISO-8601 for date/time columns.
- Use integer 0/1 for booleans.
- One schedule rule per medication in v1.

