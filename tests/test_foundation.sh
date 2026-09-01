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
    '.env.*' \
    '*.local' \
    '.venv/' \
    '.Codex/config.toml' \
    '.codex/config.toml' \
    'data/raw/' \
    'data/audio/' \
    'data/video/' \
    'data/transcripts/' \
    'docs/fase-0/evidencias/crudo/' > "$fixture/.gitignore"
  git -C "$fixture" init -q
  git -C "$fixture" config core.ignorecase false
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

audit_findings() {
  local fixture="$1"

  python3 -c '
import importlib.util
import sys

spec = importlib.util.spec_from_file_location(
    "cierre_check", "/Users/user/IgoTech/scripts/cierre_check.py"
)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
manifest = module.load_manifest(sys.argv[1])
print(module.check_auditoria(sys.argv[1], manifest))
' "$fixture"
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
  "$REPO_ROOT/docs/auditoria/README.md" \
  'AGENDADO satisface el registro del guard central, pero no autoriza `APROBADO`'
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
  "$REPO_ROOT/docs/auditoria/pendientes.md" \
  'AGENDADO no autoriza `APROBADO` cuando el riesgo no resuelto invalida un criterio de aceptación'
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

assert_unignored_sensitive_path_fails() {
  local fixture_name="$1"
  local ignored_rule="$2"
  local probe_path="$3"
  local fixture="$TEMP_ROOT/$fixture_name"

  seed_fixture "$fixture"
  rg -Fxv -- "$ignored_rule" "$fixture/.gitignore" > "$fixture/.gitignore.next"
  mv "$fixture/.gitignore.next" "$fixture/.gitignore"
  expect_status 1 "$fixture"
  rg -Fq "path must be ignored: $probe_path" "$fixture/output" ||
    fail "unignored $probe_path did not produce its readable diagnostic"
}

# Each sensitive exclusion must fail independently if its own ignore rule disappears.
assert_unignored_sensitive_path_fails unignored-env '.env' '.env'
assert_unignored_sensitive_path_fails unignored-env-pattern '.env.*' '.env.production'
assert_unignored_sensitive_path_fails unignored-python-venv '.venv/' '.venv/bin/python'
assert_unignored_sensitive_path_fails unignored-codex-config '.Codex/config.toml' '.Codex/config.toml'
assert_unignored_sensitive_path_fails unignored-lowercase-codex-config '.codex/config.toml' '.codex/config.toml'
assert_unignored_sensitive_path_fails unignored-raw 'data/raw/' 'data/raw/example.json'
assert_unignored_sensitive_path_fails unignored-audio 'data/audio/' 'data/audio/example.mp3'
assert_unignored_sensitive_path_fails unignored-video 'data/video/' 'data/video/example.mp4'
assert_unignored_sensitive_path_fails unignored-transcripts 'data/transcripts/' 'data/transcripts/example.txt'
assert_unignored_sensitive_path_fails unignored-crudo \
  'docs/fase-0/evidencias/crudo/' 'docs/fase-0/evidencias/crudo/example.bin'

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
  '.Codex/config.toml' \
  '.codex/config.toml' \
  'data/raw/' \
  'data/audio/' \
  'data/video/' \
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

duplicate_audit_id_fixture="$TEMP_ROOT/duplicate-audit-id"
seed_fixture "$duplicate_audit_id_fixture"
printf '%s\n' \
  '## [2026-08-31 10:00] AUD-001 alto — docs/a.md:1' \
  '## [2026-08-31 10:01] AUD-001 medio — docs/b.md:2' \
  > "$duplicate_audit_id_fixture/docs/auditoria/CLAUDE-OUTBOX.md"
expect_status 1 "$duplicate_audit_id_fixture"
rg -Fq 'duplicate audit ID: AUD-001' "$duplicate_audit_id_fixture/output" ||
  fail 'duplicate audit IDs did not produce a readable diagnostic'

out_of_order_audit_id_fixture="$TEMP_ROOT/out-of-order-audit-id"
seed_fixture "$out_of_order_audit_id_fixture"
printf '%s\n' \
  '## [2026-08-31 10:00] AUD-002 alto — docs/a.md:1' \
  '## [2026-08-31 10:01] AUD-001 medio — docs/b.md:2' \
  > "$out_of_order_audit_id_fixture/docs/auditoria/CLAUDE-OUTBOX.md"
expect_status 1 "$out_of_order_audit_id_fixture"
rg -Fq 'audit IDs must increase: AUD-002 before AUD-001' \
  "$out_of_order_audit_id_fixture/output" ||
  fail 'out-of-order audit IDs did not produce a readable diagnostic'

high_audit_fixture="$TEMP_ROOT/high-audit"
seed_fixture "$high_audit_fixture"
printf '%s\n' \
  'audit_outbox: docs/auditoria/CLAUDE-OUTBOX.md' \
  'audit_ledger: docs/auditoria/pendientes.md' \
  > "$high_audit_fixture/project.yml"
printf '%s\n' \
  '## [2026-08-31 10:00] AUD-001 alto — docs/a.md:1' \
  > "$high_audit_fixture/docs/auditoria/CLAUDE-OUTBOX.md"
git -C "$high_audit_fixture" add project.yml docs/auditoria
high_findings="$(audit_findings "$high_audit_fixture")"
[[ "$high_findings" == *'AUD-001 (alto) sin resolución registrada'* ]] ||
  fail 'an actual high finding without ledger resolution was not reported by cierre_check'
printf '%s\n' \
  '| AUD-001 | alto | APLICADO | corregido | prueba | 2026-08-31 |' \
  > "$high_audit_fixture/docs/auditoria/pendientes.md"
resolved_high_findings="$(audit_findings "$high_audit_fixture")"
[[ "$resolved_high_findings" == '[]' ]] ||
  fail 'a ledger row with APLICADO did not resolve the actual high finding'

printf 'test_foundation: OK\n'
