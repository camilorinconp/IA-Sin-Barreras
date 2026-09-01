#!/usr/bin/env bash

set -euo pipefail

readonly REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
readonly SOURCE_SCRIPT="$REPO_ROOT/scripts/check_foundation.sh"
readonly TEMP_ROOT="$(mktemp -d)"

cleanup() {
  rm -rf "$TEMP_ROOT"
}
trap cleanup EXIT

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

seed_fixture() {
  local fixture="$1"

  mkdir -p \
    "$fixture/.Codex/commands" \
    "$fixture/docs/auditoria" \
    "$fixture/memory" \
    "$fixture/scripts"
  touch \
    "$fixture/AGENTS.md" \
    "$fixture/CLAUDE.md" \
    "$fixture/README.md" \
    "$fixture/DECISIONES-TECNICAS.md" \
    "$fixture/project.yml" \
    "$fixture/memory/MEMORY.md" \
    "$fixture/memory/session_handover.md" \
    "$fixture/memory/project_estado_real.md" \
    "$fixture/docs/auditoria/README.md" \
    "$fixture/docs/auditoria/pendientes.md" \
    "$fixture/docs/auditoria/CLAUDE-OUTBOX.md" \
    "$fixture/.Codex/commands/inicio.md" \
    "$fixture/.Codex/commands/cierre.md"
  printf '%s\n' \
    '.env' \
    'data/raw/' \
    'data/transcripts/' > "$fixture/.gitignore"
  git -C "$fixture" init -q
  cp "$SOURCE_SCRIPT" "$fixture/scripts/check_foundation.sh"
}

expect_status() {
  local expected="$1"
  local fixture="$2"
  local actual=0

  if bash "$fixture/scripts/check_foundation.sh" >"$fixture/output" 2>&1; then
    actual=0
  else
    actual=$?
  fi

  [[ "$actual" -eq "$expected" ]] || {
    cat "$fixture/output" >&2
    fail "expected exit $expected, got $actual for $fixture"
  }
}

require_file_contains() {
  local path="$1"
  local expected="$2"

  [[ -f "$path" ]] || fail "required audit artifact is missing: $path"
  rg -Fq -- "$expected" "$path" ||
    fail "required audit convention is missing from $path: $expected"
}

[[ -f "$SOURCE_SCRIPT" ]] || fail "scripts/check_foundation.sh does not exist yet"

require_file_contains \
  "$REPO_ROOT/docs/auditoria/README.md" \
  'BORRADOR → EN_AUDITORIA → CORREGIDO | REFUTADO_CON_EVIDENCIA → APROBADO'
require_file_contains \
  "$REPO_ROOT/docs/auditoria/README.md" \
  'Codex mantiene `docs/auditoria/pendientes.md`'
require_file_contains \
  "$REPO_ROOT/docs/auditoria/README.md" \
  'Claude solo escribe en `docs/auditoria/CLAUDE-OUTBOX.md`'
require_file_contains \
  "$REPO_ROOT/docs/auditoria/README.md" \
  'sin registrar la resolución y su evidencia'
require_file_contains \
  "$REPO_ROOT/docs/auditoria/CLAUDE-OUTBOX.md" \
  '## [YYYY-MM-DD HH:MM] AUD-001 alto — ruta/archivo.md:línea'
require_file_contains \
  "$REPO_ROOT/docs/auditoria/pendientes.md" \
  '| ID | severidad | estado | resolución | evidencia | fecha |'
for resolution_state in APLICADO DESCARTADO AGENDADO; do
  require_file_contains "$REPO_ROOT/docs/auditoria/pendientes.md" "$resolution_state"
done
require_file_contains \
  "$REPO_ROOT/.claude/commands/auditar.md" \
  'solo en `docs/auditoria/CLAUDE-OUTBOX.md`'
require_file_contains \
  "$REPO_ROOT/.claude/commands/auditar.md" \
  'no marcar `APROBADO`'

complete_fixture="$TEMP_ROOT/complete"
seed_fixture "$complete_fixture"
expect_status 0 "$complete_fixture"

missing_agents_fixture="$TEMP_ROOT/missing-agents"
seed_fixture "$missing_agents_fixture"
mv "$missing_agents_fixture/AGENTS.md" "$missing_agents_fixture/AGENTS.md.absent"
expect_status 1 "$missing_agents_fixture"

unignored_env_fixture="$TEMP_ROOT/unignored-env"
seed_fixture "$unignored_env_fixture"
printf '%s\n' \
  'data/raw/' \
  'data/transcripts/' > "$unignored_env_fixture/.gitignore"
expect_status 1 "$unignored_env_fixture"

missing_outbox_fixture="$TEMP_ROOT/missing-outbox"
seed_fixture "$missing_outbox_fixture"
mv \
  "$missing_outbox_fixture/docs/auditoria/CLAUDE-OUTBOX.md" \
  "$missing_outbox_fixture/docs/auditoria/CLAUDE-OUTBOX.md.absent"
expect_status 1 "$missing_outbox_fixture"

two_failures_fixture="$TEMP_ROOT/two-failures"
seed_fixture "$two_failures_fixture"
mv "$two_failures_fixture/AGENTS.md" "$two_failures_fixture/AGENTS.md.absent"
printf '%s\n' \
  'data/raw/' \
  'data/transcripts/' > "$two_failures_fixture/.gitignore"
if bash "$two_failures_fixture/scripts/check_foundation.sh" >"$two_failures_fixture/output" 2>&1; then
  fail 'expected two simultaneous foundation violations to exit 1'
else
  status=$?
fi
[[ "$status" -eq 1 ]] || fail "expected exit 1 for simultaneous violations, got $status"
rg -Fq 'missing required file: AGENTS.md' "$two_failures_fixture/output" ||
  fail 'simultaneous violations did not report the missing AGENTS.md diagnostic'
rg -Fq 'path must be ignored: .env' "$two_failures_fixture/output" ||
  fail 'simultaneous violations did not report the .env ignore diagnostic'

printf 'test_foundation: OK\n'
