# Codex Medication Tracker Intro

This repository demonstrates:
- A simple Flutter medication tracker app (Android + iOS) with offline local storage.
- Codex skill artifacts in `skills/`.
- Per-skill agent metadata in `skills/*/agents/openai.yaml`.
- Runnable command workflows via `justfile` and `scripts/`.

## Quick Start
1. Install Flutter SDK.
2. Run `just bootstrap`.
3. Run `just lint`.
4. Run `just test`.
5. Run `just demo-codex` to inspect skills/agents/commands.

## App Features
- Medication: medicine, dosage, start and end period.
- Schedules: fixed times per day or interval hours.
- Adherence: mark Taken / Skipped and undo taken within 5 minutes.
- History: view dose logs by day.
- Local reminders: notification scheduler service included.

## Codex Intro
Read `docs/codex-intro.md` for command and skill walkthrough.

