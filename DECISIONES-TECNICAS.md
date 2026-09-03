# Decisiones técnicas

## SETTLED

| Título | Contexto completo — qué problema resuelve, causa raíz, evidencia empírica | Fecha |
|---|---|---|
| Fundación documental y auditoría separada | La especificación aprobada de 2026-08-31 define a Codex como autor y a Claude como auditor con un único outbox, para conservar trazabilidad sin que el auditor altere el artefacto revisado. | 2026-08-31 |
| Integración local separada de publicación | La rama de fundación se integró por fast-forward en `main` y pasó pruebas, build y cierre desde la ruta canónica. Se decidió no hacer push porque el workflow de `main` activa GitHub Pages y el lote local debe revisarse expresamente antes de publicarse. | 2026-09-01 |
| Entornos de dependencias aislados | Node usa dependencias locales instaladas con `npm ci`, nunca paquetes globales de aplicación. Cualquier script Python de Fase 0 debe ejecutarse desde `.venv`; esta separación evita que versiones locales o globales alteren resultados reproducibles. | 2026-09-01 |
| Alcance Fase 0 en dos niveles | Camilo aprobó 5 referentes en español y 5 en inglés: 6 núcleos con muestra de 25–35 piezas y comentarios por defecto, y 4 satélites con dossier de 8–10 piezas, pregunta de contraste fija y sin comentarios por defecto. Eloísa Wolf es núcleo especializado por decisión estratégica, sin alterar su puntaje de 69/100. | 2026-09-02 |
| Restablecimiento de roles Codex–Claude | La spec 5+5 y su primera edición del plan fueron escritas excepcionalmente mediante Claude durante el workshop, en el commit `dc95d68`, lo que se apartó de la gobernanza aprobada. No se reescribe la historia: se conserva el commit como evidencia y desde esta revisión Codex vuelve a ser autor exclusivo de código/documentación; Claude sólo audita y sólo modifica `docs/auditoria/CLAUDE-OUTBOX.md`. | 2026-09-02 |
| Clasificación editorial tras LLM Council | El council de Claude concluyó que clasificar sólo las 216 piezas candidatas sería circular. Camilo aprobó clasificar el inventario completo con evidencia literal, vacíos explícitos y un piloto Dot CSV auditado a ciegas antes de escalar. `conversion` es transversal y `largo` queda como metadato, fuera de las seis etiquetas de diversidad del selector. | 2026-09-02 |

## DESCARTADO

| Enfoque | Por qué falló exactamente — error, comportamiento observado, no teoría | Fecha |
|---|---|---|
| Sin decisiones descartadas | SIN_HALLAZGOS durante la fundación inicial. | 2026-08-31 |

## RESTRICCIONES CONFIRMADAS

| Restricción | Detalle técnico con evidencia | Fecha |
|---|---|---|
| No rediseñar la web en Fase 0 | La especificación aprobada exige conservar la web existente mientras la investigación profesional define el posicionamiento y la arquitectura editorial. | 2026-08-31 |
