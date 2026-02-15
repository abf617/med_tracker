# Codex Intro Walkthrough

## Commands
- `just bootstrap`: installs Flutter deps and checks toolchain.
- `just lint`: runs static analysis.
- `just test`: runs tests.
- `just demo-codex`: prints skills and agent metadata inventory.

## Skills
- `skills/medication-data-modeler`
- `skills/schedule-rule-author`
- `skills/notification-debugger`
- `skills/adherence-reporter`

## Agents
Each skill includes `agents/openai.yaml` with:
- display name
- short description
- default prompt

## Suggested Demo Script
1. Show `just demo-codex` output.
2. Open one skill `SKILL.md` and one `agents/openai.yaml` file.
3. Show app architecture and run `just test`.

