# Pendientes y resoluciones de auditoría

## Propósito

Ledger mantenido por Codex para registrar la resolución verificable de cada hallazgo de auditoría. No sustituye ni edita el outbox de Claude.

## Estados permitidos para críticos y altos

- `APLICADO`: la corrección se incorporó y la evidencia permite verificarla.
- `DESCARTADO`: Codex aporta evidencia de que el hallazgo no aplica o fue refutado.
- `AGENDADO`: el hallazgo conserva responsable, fecha objetivo y evidencia del riesgo aceptado.

Los hallazgos críticos y altos deben tener uno de estos tres estados para cerrar su registro en el guard central. AGENDADO no autoriza `APROBADO` cuando el riesgo no resuelto invalida un criterio de aceptación; en ese caso el objeto se mantiene en `EN_AUDITORIA` o `CORREGIDO` hasta que el riesgo cese o la evidencia lo refute.

## Ledger

| ID | severidad | estado | resolución | evidencia | fecha |
| --- | --- | --- | --- | --- | --- |

SIN_HALLAZGOS.
