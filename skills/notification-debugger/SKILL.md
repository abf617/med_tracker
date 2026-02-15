---
name: notification-debugger
description: Use when local reminder notifications for medication schedules are failing or inconsistent on device.
---

# Notification Debugger

## When to use
- Reminder not shown, duplicated, or not canceled.
- Platform behavior differs between Android and iOS.

## Workflow
1. Confirm initialization path in `app/lib/domain/services/notification_scheduler.dart`.
2. Validate permissions are requested on device.
3. Verify schedule payload (medication id, time, body text).
4. Verify cancel behavior on medication archive.
5. Capture repro and add a regression test note.

## References
- Platform notes: `references/platform-notes.md`

