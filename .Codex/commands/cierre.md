# /cierre — IA Sin Barreras

1. Ejecutar los gates declarados en [project.yml](../../project.yml): `bash scripts/check_foundation.sh` y `npm run build`.
2. Actualizar completamente [memory/session_handover.md](../../memory/session_handover.md) y contrastar [memory/project_estado_real.md](../../memory/project_estado_real.md) con evidencia.
3. Registrar un máximo de 3–4 líneas en la fila de `agenda_key` de `~/AGENDA-MAESTRO.md`.
4. Revisar [CLAUDE-OUTBOX.md](../../docs/auditoria/CLAUDE-OUTBOX.md), registrar resoluciones en [pendientes.md](../../docs/auditoria/pendientes.md) y no cerrar hallazgos sin evidencia.
5. Ejecutar `python3 /Users/user/IgoTech/scripts/cierre_check.py --repo .`, revisar `git diff --check` y hacer un commit selectivo.
