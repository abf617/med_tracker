---
name: schedule-rule-author
description: Use when implementing or modifying fixed-time and interval medication scheduling logic.
---

# Schedule Rule Author

## When to use
- User requests schedule generation changes.
- User asks about fixed times, intervals, grace windows, or due/overdue behavior.

## Workflow
1. Update rule model in `app/lib/domain/models/schedule_rule.dart` as needed.
2. Update generation logic in `app/lib/domain/services/occurrence_generator.dart`.
3. Verify state logic in `app/lib/domain/services/adherence_service.dart`.
4. Add or update unit tests under `app/test/domain/`.

## Constraints
- Fixed times are `HH:mm` local-time strings.
- Interval mode requires both `intervalHours` and `anchorTime`.
- Sort occurrences chronologically before returning.

## References
- Scheduling behavior details: `references/rules.md`

