# Estado real — IA Sin Barreras

| Frente | Estado | Evidencia | Siguiente paso |
|---|---|---|---|
| Fundación operativa | `FUNDACION_COMPLETA_LOCAL` | Tasks 1–6 integradas por fast-forward; `b863363` es el commit fundacional integrado y `main` contiene además cierres documentales posteriores; pruebas, checker, build y cierre verdes desde la ruta canónica | Mantener la fundación estable mientras se ejecuta Fase 0 |
| Investigación de referentes | `FASE_0_MUESTREO_CURADO_EN_CURSO` | Diez inventarios/muestras, seis lotes de comentarios y muestra curada de 72 piezas están documentados. Dot CSV y StatQuest tienen dossier curado; el estrato editorial fue retirado tras AUD-033. | Completar cuatro núcleos, cuatro contrastes satélite y comparativas; reauditar antes de conclusiones de Fase 0. |
| Web existente | Conservada | Aplicación Vite/React sin cambios de diseño; runbook local en `docs/operaciones/web-local.md` | Ejecutar Fase 0 sin rediseñar |
| Codex Desktop | `CONFIRMADO_POR_RESPONSABLE` | Confirmación humana recibida el 2026-09-01; no equivale a merge, push ni publicación | Usar sólo como precondición ya satisfecha del gate de integración/publicación |
| Remote móvil | `CONFIRMADO_POR_RESPONSABLE` | Confirmación humana recibida el 2026-09-01; no equivale a merge, push ni publicación | Usar sólo como precondición ya satisfecha del gate de integración/publicación |
| Codex Cloud (opcional) | `BLOQUEADO` | `origin` verificado; GitHub sólo expone `main`/`HEAD` en `898caa1`, no la rama de trabajo local | Conectar el repositorio GitHub desde Codex Cloud después de publicar la rama o commit elegido |
| Integración/publicación | `INTEGRADA_LOCAL_SIN_PUBLICAR` | `feature/fundacion-operativa` fue integrada por fast-forward y eliminada; `main` contiene `b863363` y los commits de cierre posteriores; decisión explícita: no hacer push todavía porque `main` dispara GitHub Pages | Antes de publicar, inspeccionar `origin/main..main`, revisar el efecto de Pages y aprobar el lote explícitamente |

## Bloqueos

- Cloud no está verificado por observación humana y sigue opcional. No bloquea la Fase 0 local.
- La publicación remota sigue pendiente por decisión; no bloquea la investigación documental de Fase 0.
- Dot CSV conserva la clasificación R4 sólo como archivo retirado; su muestra activa no usa estrato editorial. AUD-035 exige conservar cobertura y procedencia de fallos antes de usar la síntesis.
- La enmienda aprobada cambia análisis masivo por 72 piezas curadas; los otros referentes se analizan sin clasificador editorial, respetando evidencia y limitaciones.
- La clave de YouTube quedó configurada localmente y no se versiona. El responsable aceptó explícitamente no rotarla después de la exposición inicial; el motor `7a18849` impide nuevas fugas por URL o traceback.
