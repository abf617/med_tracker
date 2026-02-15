# Architecture

## Layers
- `domain`: core models, repository interfaces, scheduling and adherence services.
- `data`: SQLite database and repository implementations.
- `features`: screens for today, medications, schedule, history, and settings.
- `state`: ChangeNotifier classes coordinating repositories and UI.

## Data Flow
1. User edits medication and schedule in UI.
2. Notifiers persist data through repositories.
3. Today screen joins generated occurrences with dose logs.
4. History screen queries logs by date.

## Persistence
- SQLite tables:
  - `medications`
  - `schedule_rules`
  - `dose_logs`

## Notifications
- Local notification scheduler service exists under `domain/services/notification_scheduler.dart`.

