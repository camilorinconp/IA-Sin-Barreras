# Handover de sesión (compacto)

## Estado actual (2026-09-02)
- Fundación operativa completa y estable.
- Fase 0 habilitada localmente; no se ha ejecutado clasificación ni muestreo todavía.
- Alcance estratégico confirmado: **5 referencias en inglés + 5 en español**; foco operativo **6 núcleos + 4 satélites**, con Eloísa Wolf como núcleo especializado.

## Archivos relevantes de referencia
- `memory/project_estado_real.md`
- `docs/superpowers/plans/2026-08-31-fase-0-investigacion.md`
- `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md`
- `docs/operaciones/web-local.md`
- `docs/operaciones/codex-desktop-mobile.md`
- `docs/auditoria/CLAUDE-OUTBOX.md`
- `DECISIONES-TECNICAS.md`

## Decisiones confirmadas
- `YOUTUBE_API_KEY` vigente y sin rotar por decisión actual.
- Aislamiento de entornos: frontend con dependencias locales (`npm ci`) y scripts Python de Fase 0 en `.venv`.
- No rediseñar la web durante Fase 0.
- No hacer push a `main` sin aprobación explícita de integración/publicación (por `GitHub Pages`).
- Desktop y Remote: confirmados por responsable como precondición de gate; no equivalen a autorización de push ni de Fase 0.
- Modo ahorro vigente hasta el 2026-09-09 inclusive: Luna para documentación y análisis; Spark únicamente para implementaciones acotadas; sin subagentes en paralelo; autorización explícita de Camilo antes de usar Terra o Sol. Terra se conserva como arquitectura permanente tras este ciclo.

## Siguiente acción
- Documentación actualizada y en pausa de clasificación: pasar a la etapa de inventario/documentación de referentes y preparar insumos base antes de empezar sampleo profundo.
