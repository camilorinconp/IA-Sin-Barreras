#!/usr/bin/env bash

set -uo pipefail

readonly REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

required=(AGENTS.md CLAUDE.md README.md DECISIONES-TECNICAS.md project.yml
  memory/MEMORY.md memory/session_handover.md memory/project_estado_real.md
  docs/auditoria/README.md docs/auditoria/pendientes.md
  docs/auditoria/CLAUDE-OUTBOX.md .Codex/commands/inicio.md .Codex/commands/cierre.md)

errors=()

for path in "${required[@]}"; do
  [[ -f "$path" ]] || errors+=("missing required file: $path")
done

for ignored_path in .env data/raw/example.json data/transcripts/example.txt; do
  git check-ignore -q "$ignored_path" || errors+=("path must be ignored: $ignored_path")
done

if (( ${#errors[@]} > 0 )); then
  printf 'foundation: ERROR\n' >&2
  printf '%s\n' "${errors[@]}" >&2
  exit 1
fi

printf 'foundation: OK\n'
