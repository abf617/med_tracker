# Agent Notes (Windows)

- Preferred shell: PowerShell (not Git Bash) for this repo.
- Reason: Flutter + `.ps1` scripts are more reliable on Windows PATH and encoding behavior.

## Standard run sequence
1. `cd C:\repo`
2. `./scripts/bootstrap.ps1`
3. `./scripts/lint.ps1`
4. `./scripts/test.ps1`
5. `./scripts/demo-codex.ps1`

## If Flutter is not found
- Run in PowerShell session:
  - `$env:Path += ";C:\Users\<your-user>\flutter\bin"`
  - `flutter --version`

## Project quick map
- App: `app/`
- Skills: `skills/`
- Scripts: `scripts/`
- Docs: `docs/`
