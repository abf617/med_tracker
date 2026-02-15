---
name: adherence-reporter
description: Use when building or changing adherence summaries, history views, and completion metrics.
---

# Adherence Reporter

## When to use
- User wants completion %, missed doses, or trends.
- History UI or reporting output must change.

## Workflow
1. Use logs from `DoseLogRepository` for range queries.
2. Combine logs with generated occurrences for denominator math.
3. Update presentation in `History`/`Today` screens and tests.

## Rules
- Completed = explicit taken log.
- Skipped = explicit skipped log.
- Overdue = no log and now past grace window.

## References
- Metrics definitions: `references/metrics.md`

