# IA Sin Barreras — índice operativo

## Fuente de verdad

- [Especificación de fundación y Fase 0](docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md)
- [Plan de implementación](docs/superpowers/plans/2026-08-31-fundacion-operativa.md)
- [Posicionamiento](docs/estrategia/posicionamiento.md)
- [Manifiesto verificable](project.yml)

## Estado y continuidad

- [Índice de memoria](memory/MEMORY.md)
- [Handover de sesión](memory/session_handover.md)
- [Estado real](memory/project_estado_real.md)
- [Stack de referencia](memory/reference_stack.md)

## Auditoría y operación

- [Canal de auditoría](docs/auditoria/README.md)
- [Pendientes y resoluciones](docs/auditoria/pendientes.md)
- [Outbox exclusivo de Claude](docs/auditoria/CLAUDE-OUTBOX.md)
- [Operación local de la web](docs/operaciones/web-local.md)
- [Runbook Desktop, Remote y Cloud](docs/operaciones/codex-desktop-mobile.md)
- [Enrutamiento de modelos y subagentes](docs/operaciones/model-routing.md)
- [Inicio de sesión](.Codex/commands/inicio.md)
- [Cierre de sesión](.Codex/commands/cierre.md)

Antes de delegar una tarea compleja, Codex lee la política de enrutamiento y solo paraleliza unidades independientes con un único escritor por ruta. Codex escribe código y documentación; Claude solo modifica el outbox de auditoría. No se rediseña la web antes de cerrar la Fase 0.
