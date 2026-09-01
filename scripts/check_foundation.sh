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

for ignored_path in \
  .env \
  .env.production \
  .venv/bin/python \
  .Codex/config.toml \
  .codex/config.toml \
  data/raw/example.json \
  data/audio/example.mp3 \
  data/video/example.mp4 \
  data/transcripts/example.txt \
  docs/fase-0/evidencias/crudo/example.bin; do
  git check-ignore -q "$ignored_path" || errors+=("path must be ignored: $ignored_path")
done

audit_outbox="docs/auditoria/CLAUDE-OUTBOX.md"
seen_audit_numbers=" "
last_audit_number=-1
last_audit_label=""
line_number=0

while IFS= read -r line || [[ -n "$line" ]]; do
  ((line_number += 1))
  if [[ "$line" =~ ^##[[:space:]]+\[.*\][[:space:]]+AUD-([0-9]+)[[:space:]]+ ]]; then
    audit_number_text="${BASH_REMATCH[1]}"
    audit_number=$((10#$audit_number_text))
    audit_label="AUD-$audit_number_text"

    if [[ "$seen_audit_numbers" == *" $audit_number "* ]]; then
      errors+=("duplicate audit ID: $audit_label (line $line_number)")
    elif (( audit_number <= last_audit_number )); then
      errors+=("audit IDs must increase: $last_audit_label before $audit_label (line $line_number)")
    fi

    seen_audit_numbers+="$audit_number "
    last_audit_number=$audit_number
    last_audit_label="$audit_label"
  fi
done < "$audit_outbox"

if (( ${#errors[@]} > 0 )); then
  printf 'foundation: ERROR\n' >&2
  printf '%s\n' "${errors[@]}" >&2
  exit 1
fi

printf 'foundation: OK\n'
