# Objetos de auditoría cerrados

## Propósito

Historial mantenido por Codex de objetos que alcanzaron `APROBADO` con sus resoluciones y evidencia ya registradas en `pendientes.md`.

## Regla de cierre

Un objeto solo se registra aquí tras recorrer `BORRADOR → EN_AUDITORIA → CORREGIDO | REFUTADO_CON_EVIDENCIA → APROBADO`. No se archiva como aprobado mientras conserve un hallazgo crítico o alto sin estado `APLICADO`, `DESCARTADO` o `AGENDADO` en el ledger.

## Objetos

| Objeto | Estado | Auditoría | Evidencia | Gate humano |
| --- | --- | --- | --- | --- |
| `fase-0/seleccion-referentes` | `APROBADO` | `AUD-020`, `AUD-021`, `AUD-022` | Metodología, longlist 6+6, matriz y ledger por criterio; 77/77 puntajes 4–5, aritmética y fuentes re-auditadas. | `PENDIENTE_CAMILO`: sólo Camilo puede aprobar o ajustar los seis `reference_id` antes de Task 8. |
