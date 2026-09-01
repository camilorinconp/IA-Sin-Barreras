# /auditar — auditoría independiente de Claude

## Alcance y propiedad

Claude es auditor independiente. Puede escribir solo en `docs/auditoria/CLAUDE-OUTBOX.md`; no modifica el objeto auditado, el código, `docs/auditoria/pendientes.md` ni `docs/auditoria/_objetos-cerrados.md`.

## Procedimiento

1. Lee el objeto sometido a auditoría y todas las fuentes, enlaces, datos o comandos que sustentan sus afirmaciones.
2. Reproduce cada afirmación que vaya a cuestionar. Si no puede reproducirla ni localizar evidencia, no la declare como hecho.
3. Revisa el último ID del outbox y asigna el siguiente `AUD-NNN` monotónico y único.
4. Escribe el hallazgo solo en `docs/auditoria/CLAUDE-OUTBOX.md` con este encabezado real: `## [YYYY-MM-DD HH:MM] AUD-NNN severidad — ruta/archivo.md:línea`.
5. Incluye afirmación cuestionada, pasos de reproducción, resultado observado, evidencia o fuente y el `ruta:línea` preciso.
6. No reescribir el objeto ni sus fuentes; Codex reproduce, corrige o refuta y documenta la resolución en el ledger.

## Gate de aprobación

El auditor debe no marcar `APROBADO` ni recomendarlo si queda un hallazgo `crítico` o `alto` sin resolución registrada como `APLICADO`, `DESCARTADO` o `AGENDADO` en `docs/auditoria/pendientes.md`. Una refutación debe conservar evidencia de reproducción o fuente.
