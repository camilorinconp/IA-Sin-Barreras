# Estado real — IA Sin Barreras

| Frente | Estado | Evidencia | Siguiente paso |
|---|---|---|---|
| Fundación operativa | `FUNDACION_COMPLETA_LOCAL` | Tasks 1–6 integradas por fast-forward; `b863363` es el commit fundacional integrado y `main` contiene además cierres documentales posteriores; pruebas, checker, build y cierre verdes desde la ruta canónica | Mantener la fundación estable mientras se ejecuta Fase 0 |
| Investigación de referentes | `PILOTO_EDITORIAL_BLOQUEADO_AUD-031` | Dot CSV clasificó 231 IDs y regeneró 30 piezas con motor `a287bbd`; Claude detectó 8/42 falsos positivos semánticos (19,0 %) y bloqueó el escalamiento | Corregir H28–H33, regenerar Dot CSV y reauditar antes de tocar otros nueve canales |
| Web existente | Conservada | Aplicación Vite/React sin cambios de diseño; runbook local en `docs/operaciones/web-local.md` | Ejecutar Fase 0 sin rediseñar |
| Codex Desktop | `CONFIRMADO_POR_RESPONSABLE` | Confirmación humana recibida el 2026-09-01; no equivale a merge, push ni publicación | Usar sólo como precondición ya satisfecha del gate de integración/publicación |
| Remote móvil | `CONFIRMADO_POR_RESPONSABLE` | Confirmación humana recibida el 2026-09-01; no equivale a merge, push ni publicación | Usar sólo como precondición ya satisfecha del gate de integración/publicación |
| Codex Cloud (opcional) | `BLOQUEADO` | `origin` verificado; GitHub sólo expone `main`/`HEAD` en `898caa1`, no la rama de trabajo local | Conectar el repositorio GitHub desde Codex Cloud después de publicar la rama o commit elegido |
| Integración/publicación | `INTEGRADA_LOCAL_SIN_PUBLICAR` | `feature/fundacion-operativa` fue integrada por fast-forward y eliminada; `main` contiene `b863363` y los commits de cierre posteriores; decisión explícita: no hacer push todavía porque `main` dispara GitHub Pages | Antes de publicar, inspeccionar `origin/main..main`, revisar el efecto de Pages y aprobar el lote explícitamente |

## Bloqueos

- Cloud no está verificado por observación humana y sigue opcional. No bloquea la Fase 0 local.
- La publicación remota sigue pendiente por decisión; no bloquea la investigación documental de Fase 0.
- Dot CSV tiene `clasificacion-editorial.json`, pero su piloto está bloqueado por `AUD-031`; los nueve referentes restantes aún conservan muestras candidatas.
- La clasificación y regeneración de los otros nueve canales están bloqueadas hasta corregir `AUD-031/H28`–`H33` y aprobar una reauditoría ciega del piloto Dot CSV.
- La clave de YouTube quedó configurada localmente y no se versiona. El responsable aceptó explícitamente no rotarla después de la exposición inicial; el motor `7a18849` impide nuevas fugas por URL o traceback.
