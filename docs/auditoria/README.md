# Auditoría — IA Sin Barreras

## Propósito

Canal versionado para auditar de forma independiente los artefactos que Codex produce. Claude registra hallazgos reproducibles en el outbox; Codex conserva la resolución y su evidencia en el ledger, sin sobrescribir evidencia.

## Flujo de un artefacto

`BORRADOR → EN_AUDITORIA → CORREGIDO | REFUTADO_CON_EVIDENCIA → APROBADO`

Codex abre el objeto en `EN_AUDITORIA` con sus fuentes y evidencia mínima. Claude verifica las afirmaciones, registra hallazgos y devuelve el objeto a Codex. Codex reproduce cada hallazgo, corrige o refuta con evidencia y actualiza el ledger. Camilo da la aprobación estratégica final cuando corresponda.

Un hallazgo crítico o alto bloquea `APROBADO` hasta que su fila del ledger tenga estado `APLICADO`, `DESCARTADO` o `AGENDADO`. AGENDADO satisface el registro del guard central, pero no autoriza `APROBADO` cuando el riesgo no resuelto invalida un criterio de aceptación: el objeto permanece en `EN_AUDITORIA` o `CORREGIDO` hasta que el riesgo cese o la evidencia lo refute. Una refutación conserva la reproducción fallida o la fuente que la demuestra. Está prohibido cerrar o eliminar un hallazgo válido sin registrar la resolución y su evidencia.

## Propiedad de archivos

- Codex escribe código y documentación, y Codex mantiene `docs/auditoria/pendientes.md` y `_objetos-cerrados.md`.
- Claude solo escribe en `docs/auditoria/CLAUDE-OUTBOX.md`; no reescribe el objeto auditado ni el ledger.
- El outbox es evidencia inmutable de auditoría: Codex no borra ni cierra sus hallazgos de forma silenciosa.

## Evidencia mínima

Cada hallazgo debe incluir ID, severidad, `ruta:línea`, afirmación cuestionada, pasos de reproducción y evidencia o fuente. Cada resolución debe citar el mismo ID, su estado permitido, la evidencia verificable y la fecha.

## Archivos

- [Outbox exclusivo de Claude](CLAUDE-OUTBOX.md)
- [Pendientes y resoluciones de Codex](pendientes.md)
- [Objetos cerrados con evidencia](./_objetos-cerrados.md)
