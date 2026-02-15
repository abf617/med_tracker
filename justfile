set shell := ["powershell", "-NoProfile", "-Command"]

bootstrap:
  ./scripts/bootstrap.ps1

lint:
  ./scripts/lint.ps1

test:
  ./scripts/test.ps1

demo-codex:
  ./scripts/demo-codex.ps1

