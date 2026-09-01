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
| AUD-001 | alto | APLICADO | Se retiró del handover de IgoTech la orden de migrar un repositorio ya migrado y se fijó la integración como gate externo. | IgoTech commit `dda761f`; `IgoTech:memory/session_handover.md` delta 2026-09-01; cierre guard P0:0/P1:0. | 2026-09-01 |
| AUD-002 | alto | APLICADO | El runbook documenta el workflow versionado de Pages, su disparo en push a main, la segunda ruta `gh-pages` y el gate previo a publicar. | `docs/operaciones/web-local.md`; `.github/workflows/deploy.yml`; sin push ejecutado. | 2026-09-01 |
| AUD-003 | alto | APLICADO | Task 6 ya no ordena push de `main`; merge/push pasan al gate humano de `finishing-a-development-branch` con tests desde la ruta canónica. | `docs/superpowers/plans/2026-08-31-fundacion-operativa.md`, Task 6 Step 5; rama conservada `feature/fundacion-operativa`. | 2026-09-01 |
| AUD-004 | medio | APLICADO | El documento alternativo quedó etiquetado como insumo histórico no vigente y enlaza la fuente estratégica actual. | `READMEPROYECT.md:1-7`. | 2026-09-01 |
| AUD-005 | medio | APLICADO | Se añadió la exclusión exacta `.Codex/config.toml` y el guard la exige de forma portable. | RED: fixture `unignored-codex-config` salió 0 y falló la suite; GREEN: `test_foundation: OK`, `foundation: OK`; `.gitignore`, `tests/test_foundation.sh`, `scripts/check_foundation.sh`. | 2026-09-01 |
| AUD-006 | medio | APLICADO | La matriz apunta a `proyectos/IA-Sin-Barreras/docs/` y declara fundación en auditoría con gates pendientes. | IgoTech commit `dda761f`; `IgoTech:docs/portafolio/README.md`. | 2026-09-01 |
| AUD-007 | bajo | APLICADO | Los índices de Codex y Claude enlazan ambos runbooks y `project.yml` los incluye como documentos críticos. | `AGENTS.md`, `CLAUDE.md`, `project.yml`. | 2026-09-01 |
| AUD-008 | bajo | APLICADO | El árbol objetivo incluye manifiesto, operaciones, auditor, CI heredado, guard, pruebas y el insumo histórico. | `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md`, sección 5. | 2026-09-01 |
| AUD-009 | medio | APLICADO | El cierre de Fase 0 ya no ordena pushes directos; delega integración y publicación al gate externo, con verificación de rama, rutas canónicas y efecto de Pages. | `docs/superpowers/plans/2026-08-31-fase-0-investigacion.md`, Step 6; sin merge/push ejecutado. | 2026-09-01 |
| AUD-010 | bajo | APLICADO | IgoTech ya no asigna la publicación a Task 6 ni anuncia como pendiente una tarea documental ya cumplida. | `IgoTech:memory/session_handover.md`, `IgoTech:docs/portafolio/README.md`; commit selectivo y guard indicados en el reporte. | 2026-09-01 |
| AUD-011 | bajo | APLICADO | El Step 4 del plan ya exige la misma secuencia que memoria y Step 5: Desktop/Remote, integración/publicación gobernada y sólo después Fase 0. | `docs/superpowers/plans/2026-08-31-fundacion-operativa.md`, Task 6 Step 4. | 2026-09-01 |
| AUD-012 | bajo | APLICADO | DT-062 distingue lista vacía (P0) de fallo de Git al inspeccionar rutas (P1 `NO VERIFICADO`); ninguno preserva frescura. Se añadió frontera que reproduce el P1 sin P0. | IgoTech commit `5485225`; `IgoTech:tests/test_cierre_check.py`, `test_POS_18_git_no_puede_listar_rutas_da_P1_NO_VERIFICADO`; suite 29/29. | 2026-09-01 |
| AUD-013 | bajo | APLICADO | La excepción outbox-only conserva el veredicto conforme pero ya devuelve un estado distinguible y emite un `INFO` que cuenta los commits posteriores observados; no afirma que no hubo descendientes. | IgoTech commit `af8f9e5`; RED enfocado 26/1, GREEN CausaE 26/26 y módulo 49/49; `test_NEG_27_append_fresco_no_afirma_que_no_hubo_commits`. | 2026-09-01 |
| AUD-014 | medio | DESCARTADO | La regla `.env` no cubre `.env.local`; el sondeo de `.env.local` verifica específicamente `.env.*`. El fixture conserva `.env`, retira sólo `.env.*` y el guard falla con el diagnóstico esperado. | `git check-ignore -v .env` → `.gitignore:30:.env`; `git check-ignore -v .env.local` → `.gitignore:31:.env.*`; `bash tests/test_foundation.sh` y `bash scripts/check_foundation.sh` verdes. | 2026-09-01 |
| AUD-015 | medio | APLICADO | Se asentó la confirmación del responsable en el runbook con estado y límites explícitos, y se alinearon README y superficies vivas de IgoTech: confirma sólo la precondición del gate; no autoriza merge, push, publicación ni Fase 0. | `docs/operaciones/codex-desktop-mobile.md`, `README.md`, `memory/project_estado_real.md`, `memory/session_handover.md`, `IgoTech:docs/portafolio/README.md`, `IgoTech:memory/session_handover.md`. | 2026-09-01 |
| AUD-016 | medio | APLICADO | El guard ahora sondea `.env.production`, que no queda cubierto por la regla genérica `*.local`; el fixture conserva esa regla para reproducir el `.gitignore` real y demuestra que retirar sólo `.env.*` falla. | RED: `test_foundation` devolvió 0 al retirar `.env.*` porque `.env.local` seguía cubierto por `*.local`. GREEN: `git check-ignore -v .env.production` y `.env.local` → `.gitignore:31:.env.*`; `bash tests/test_foundation.sh` y `bash scripts/check_foundation.sh` verdes. | 2026-09-01 |
| AUD-017 | bajo | APLICADO | `b863363` quedó descrito como commit fundacional integrado y no como HEAD mutable; las superficies vivas declaran que `main` contiene además cierres posteriores. | `README.md`, `memory/project_estado_real.md`, `memory/session_handover.md`; el gate de publicación sigue inspeccionando `origin/main..main`. | 2026-09-01 |
| AUD-018 | bajo | APLICADO | `.venv/` quedó ignorado y el checker sondea `.venv/bin/python`; un fixture negativo retira sólo esa regla y exige fallo con diagnóstico legible. | RED: `tests/test_foundation.sh` obtuvo `expected exit 1, got 0` para `unignored-python-venv`; GREEN: suite y checker verdes tras `.gitignore` + `scripts/check_foundation.sh`. | 2026-09-01 |
| AUD-019 | bajo | APLICADO | `NO_PUBLICAR_AUN` se añadió al vocabulario cerrado del runbook con límites y gate explícitos. | `docs/operaciones/codex-desktop-mobile.md`, sección Estados de evidencia y registro de integración local. | 2026-09-01 |
| AUD-020 | medio | APLICADO | Se alineó el estado de auditoría del artefacto metodológico con el objeto y manifiesto; tras la auditoría queda `APROBADO`, mientras la selección humana continúa independiente en `PENDIENTE_CAMILO`. | `docs/fase-0/00-metodologia.md:5-6`; `docs/fase-0/02-matriz-seleccion.md:5-6`; `docs/fase-0/evidencias/manifest.json` (`status`, `audit`, `human_selection_gate`); outbox `AUD-020`. | 2026-09-01 |
