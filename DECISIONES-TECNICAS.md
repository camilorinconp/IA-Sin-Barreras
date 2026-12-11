# Decisiones técnicas

## SETTLED

| Título | Contexto completo — qué problema resuelve, causa raíz, evidencia empírica | Fecha |
|---|---|---|
| Fundación documental y auditoría separada | La especificación aprobada de 2026-08-31 define a Codex como autor y a Claude como auditor con un único outbox, para conservar trazabilidad sin que el auditor altere el artefacto revisado. | 2026-08-31 |
| Integración local separada de publicación | La rama de fundación se integró por fast-forward en `main` y pasó pruebas, build y cierre desde la ruta canónica. Se decidió no hacer push porque el workflow de `main` activa GitHub Pages y el lote local debe revisarse expresamente antes de publicarse. | 2026-09-01 |
| Entornos de dependencias aislados | Node usa dependencias locales instaladas con `npm ci`, nunca paquetes globales de aplicación. Cualquier script Python de Fase 0 debe ejecutarse desde `.venv`; esta separación evita que versiones locales o globales alteren resultados reproducibles. | 2026-09-01 |
| Enrutamiento nativo de modelos en Codex | Se adopta Terra Medium en velocidad estándar como coordinador, Luna Low para exploración, Spark Medium para implementación acotada y Sol High para revisión crítica. La configuración usa subagentes nativos con máximo tres hilos, agentes de revisión en solo lectura y un único escritor por ruta; se retiró `service_tier = "priority"` porque la CLI lo mostraba como `fast`, contrario al objetivo de contener consumo. | 2026-09-02 |

## DESCARTADO

| Enfoque | Por qué falló exactamente — error, comportamiento observado, no teoría | Fecha |
|---|---|---|
| Sin decisiones descartadas | SIN_HALLAZGOS durante la fundación inicial. | 2026-08-31 |

## RESTRICCIONES CONFIRMADAS

| Restricción | Detalle técnico con evidencia | Fecha |
|---|---|---|
| No rediseñar la web en Fase 0 | La especificación aprobada exige conservar la web existente mientras la investigación profesional define el posicionamiento y la arquitectura editorial. | 2026-08-31 |
