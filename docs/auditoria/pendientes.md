# Pendientes y resoluciones de auditoría

## Propósito

Ledger mantenido por Codex para registrar la resolución verificable de cada hallazgo de auditoría. No sustituye ni edita el outbox de Claude.

## Estados permitidos para críticos y altos

- `APLICADO`: la corrección se incorporó y la evidencia permite verificarla.
- `DESCARTADO`: Codex aporta evidencia de que el hallazgo no aplica o fue refutado.
- `AGENDADO`: el hallazgo conserva responsable, fecha objetivo y evidencia del riesgo aceptado.

Los hallazgos críticos y altos deben tener uno de estos tres estados antes de que el objeto avance a `APROBADO`.

## Ledger

| ID | severidad | estado | resolución | evidencia | fecha |
| --- | --- | --- | --- | --- | --- |

SIN_HALLAZGOS.
