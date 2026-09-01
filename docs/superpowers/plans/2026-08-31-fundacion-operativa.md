# Fundación operativa de IA Sin Barreras — Plan de implementación

> **Estado de ejecución (2026-09-01): FUNDACIÓN IMPLEMENTADA Y CERRADA TÉCNICAMENTE.** Las Tasks 1–6 y sus 36 pasos se ejecutaron y están registrados como históricos (`[x]`). No se reejecutan el enrolamiento ni la migración: sus comandos quedan como evidencia reproducible, no como instrucciones vigentes. La confirmación posterior del responsable sobre Desktop/Remote sólo habilita el gate de integración; no autoriza integración, publicación ni Fase 0.

**Goal:** Dejar IA Sin Barreras migrado, enrolado y operable como laboratorio público de IA aplicada, con GitHub como fuente única y un canal verificable de autoría Codex/auditoría Claude.

**Architecture:** El repositorio web existente se conserva y se mueve con el migrador oficial de IgoTech. La gobernanza se añade como una capa documental ligera sobre el mismo repositorio, sin anidar otros proyectos ni rediseñar la web; `youtube-analyzer` permanece como motor hermano.

**Tech Stack:** Git, Bash, Markdown, YAML, Vite/React, GitHub, Codex Desktop/Remote, guard de IgoTech.

**Spec:** `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md`

## Global Constraints

- La ruta canónica final es `/Users/user/proyectos/IA-Sin-Barreras`.
- La migración se ejecuta con `/Users/user/IgoTech/scripts/migrar-proyecto.sh`, uno a uno y con árbol limpio.
- No se dejan symlinks permanentes ni copias manuales en la ruta antigua.
- Codex escribe código y documentación; Claude solo escribe hallazgos en `docs/auditoria/CLAUDE-OUTBOX.md`.
- `AGENTS.md` y `CLAUDE.md` son índices; el detalle vive en `docs/` y `memory/`.
- GitHub es la fuente única; `.env`, secretos, audio, video y transcripciones completas de terceros quedan fuera de Git.
- No se rediseña la web y no se incorporan GovTech, MVPAlcaldiLocal ni `youtube-analyzer` dentro de este repositorio.
- Toda decisión estratégica requiere aprobación de Camilo; todo hallazgo crítico o alto debe tener estado `APLICADO`, `DESCARTADO` o `AGENDADO` antes de aprobar un artefacto.

---

## Mapa de archivos

**IA Sin Barreras — crear:**

- `AGENTS.md`: índice durable para Codex.
- `CLAUDE.md`: índice y límite operativo del auditor.
- `project.yml`: contrato verificable con la matriz IgoTech.
- `.env.example`: nombres de variables sin secretos.
- `.Codex/commands/inicio.md`: carga mínima de contexto.
- `.Codex/commands/cierre.md`: verificación, memoria, agenda y commit selectivo.
- `memory/MEMORY.md`: conocimiento durable del proyecto.
- `memory/session_handover.md`: siguiente acción y bloqueo vigente.
- `memory/project_estado_real.md`: estado contrastado con evidencia.
- `memory/reference_stack.md`: fuentes técnicas estables.
- `docs/estrategia/posicionamiento.md`: arquitectura de marca y filtro de iniciativas.
- `docs/auditoria/{README.md,pendientes.md,CLAUDE-OUTBOX.md,_objetos-cerrados.md}`: canal dual-agente.
- `docs/operaciones/codex-desktop-mobile.md`: runbook comprobable de Desktop, Remote y Cloud.
- `scripts/check_foundation.sh`: verificador local de estructura, exclusiones y propiedad del canal.
- `tests/test_foundation.sh`: pruebas del verificador.

**IA Sin Barreras — modificar:**

- `README.md`: tablero ejecutivo; preservar instrucciones de la web mediante enlace a `docs/operaciones/web-local.md`.
- `.gitignore`: excluir secretos y crudos de investigación.

**IgoTech — modificar selectivamente:**

- `.claude/skills/igotech-crossrepo/fleet.repos`: registrar alias y ruta antes de migrar.
- `README.md`, `CLAUDE.md`, `docs/portafolio/README.md`: enrolamiento del laboratorio.
- `DECISIONES-TECNICAS.md`: indexar la decisión de encaje marca-impacto, sin tratarla como SaaS multi-tenant.
- `docs/portafolio/guard/projects.yml`: entrada requerida mientras continúe como registro operativo.
- `scripts/pii_scan_portafolio.sh`: sustituir la única ruta operativa antigua.

**Global — modificar:**

- `/Users/user/AGENDA-MAESTRO.md`: una fila cuyo texto coincida con `project.yml.agenda_key`.

---

### Task 1: Enrolar el repositorio en la matriz antes del movimiento

> **Histórico cerrado:** esta tarea se ejecutó antes de la migración. No volver a enrolar ni aplicar sus comandos sobre el estado actual.

**Files:**
- Modify: `/Users/user/IgoTech/.claude/skills/igotech-crossrepo/fleet.repos`
- Modify: `/Users/user/IgoTech/README.md`
- Modify: `/Users/user/IgoTech/CLAUDE.md`
- Modify: `/Users/user/IgoTech/docs/portafolio/README.md`
- Modify: `/Users/user/IgoTech/DECISIONES-TECNICAS.md`
- Modify: `/Users/user/IgoTech/docs/portafolio/guard/projects.yml`
- Modify: `/Users/user/AGENDA-MAESTRO.md`

**Interfaces:**
- Consumes: DT-026, DT-041 y el contrato de marca de la especificación.
- Produces: alias `iasinbarreras`, `agenda_key: "IA Sin Barreras — laboratorio público de IA aplicada"` y ruta pre-migración reconocida por el migrador.

- [x] **Step 1: Capturar el estado inicial y demostrar que el proyecto aún no está enrolado**

Run:

```bash
rg -n "IA-Sin-Barreras|IA Sin Barreras|iasinbarreras" \
  /Users/user/IgoTech/.claude/skills/igotech-crossrepo/fleet.repos \
  /Users/user/IgoTech/docs/portafolio/guard/projects.yml \
  /Users/user/IgoTech/docs/portafolio/README.md \
  /Users/user/AGENDA-MAESTRO.md
```

Expected: no entrada canónica completa en los cuatro registros; las menciones históricas no cuentan como enrolamiento.

- [x] **Step 2: Añadir el contrato de enrolamiento con cambios selectivos**

Usar estos valores exactos en todos los registros:

```yaml
alias: iasinbarreras
name: IA-Sin-Barreras
path: /Users/user/proyectoslovable/IA-Sin-Barreras
agenda_key: "IA Sin Barreras — laboratorio público de IA aplicada"
line: marca-impacto
criticality: medium
kind: laboratorio-editorial
fit: satelite
client_first: true
```

La decisión técnica debe declarar: Camilo Rincón es la voz visible; IA Sin Barreras es el laboratorio público; IgoTech implementa profesionalmente; no existe autorización para infraestructura SaaS multi-tenant.

- [x] **Step 3: Verificar que las llaves concuerdan antes de migrar**

Run:

```bash
rg -n "iasinbarreras=.*/proyectoslovable/IA-Sin-Barreras" /Users/user/IgoTech/.claude/skills/igotech-crossrepo/fleet.repos
rg -n "IA Sin Barreras — laboratorio público de IA aplicada" /Users/user/AGENDA-MAESTRO.md
rg -n "IA-Sin-Barreras|iasinbarreras" /Users/user/IgoTech/docs/portafolio/guard/projects.yml
```

Expected: las tres búsquedas encuentran exactamente la identidad acordada.

- [x] **Step 4: Ejecutar los checks de la matriz**

Run:

```bash
bash /Users/user/IgoTech/scripts/hooks/test_drift.sh
python3 /Users/user/IgoTech/scripts/cierre_check.py --repo /Users/user/IgoTech
```

Expected: pruebas del hook pasan; cualquier hallazgo preexistente queda distinguido de los cambios de esta tarea.

- [x] **Step 5: Commit selectivo de la matriz**

```bash
git -C /Users/user/IgoTech add \
  .claude/skills/igotech-crossrepo/fleet.repos README.md CLAUDE.md \
  docs/portafolio/README.md DECISIONES-TECNICAS.md docs/portafolio/guard/projects.yml
git -C /Users/user/IgoTech commit -m "chore: enrolar IA Sin Barreras en el portafolio"
```

Registrar la actualización de `AGENDA-MAESTRO.md` como documento global; no incluir otros cambios del home ni usar `git add -A`.

### Task 2: Migrar el repositorio con gates de seguridad

> **Histórico cerrado:** esta tarea movió el repositorio a la ruta canónica. No volver a ejecutar dry-run, migración ni reescrituras contra la ruta antigua.

**Files:**
- Move: `/Users/user/proyectoslovable/IA-Sin-Barreras` → `/Users/user/proyectos/IA-Sin-Barreras`
- Modify: `/Users/user/IgoTech/scripts/pii_scan_portafolio.sh:37`
- Modify automatically: registros enrolados que contengan la ruta antigua

**Interfaces:**
- Consumes: alias y ruta registrados por Task 1.
- Produces: repositorio Git funcional en la ruta canónica con remoto, rama e historial intactos.

- [x] **Step 1: Verificar precondiciones destructivas**

Run:

```bash
git -C /Users/user/proyectoslovable/IA-Sin-Barreras status --porcelain
git -C /Users/user/proyectoslovable/IA-Sin-Barreras branch --show-current
git -C /Users/user/proyectoslovable/IA-Sin-Barreras remote -v
test ! -e /Users/user/proyectos/IA-Sin-Barreras
```

Expected: salida de estado vacía, rama `main`, remoto GitHub esperado y destino inexistente. Si alguna condición falla, detener esta tarea sin mover archivos.

- [x] **Step 2: Ejecutar el dry-run oficial**

Run:

```bash
SRC_ROOT=/Users/user/proyectoslovable \
  /Users/user/IgoTech/scripts/migrar-proyecto.sh IA-Sin-Barreras --class active
```

Expected: origen y destino correctos, repositorio limpio y los registros de Task 1 incluidos en el plan de reescritura.

- [x] **Step 3: Ejecutar la migración oficial**

Run:

```bash
SRC_ROOT=/Users/user/proyectoslovable \
  /Users/user/IgoTech/scripts/migrar-proyecto.sh IA-Sin-Barreras --class active --apply
```

Expected: `OK` para movimiento, reescritura de registros y verificaciones; no se crea symlink en la ruta anterior.

- [x] **Step 4: Corregir la referencia operativa que no cubra el migrador**

Cambiar en `pii_scan_portafolio.sh`:

```text
/Users/user/proyectoslovable/IA-Sin-Barreras
```

por:

```text
/Users/user/proyectos/IA-Sin-Barreras
```

No modificar `docs/portafolio/2026-07-24-barrido-pii-documentacion-codigo.md`; es evidencia histórica fechada.

- [x] **Step 5: Verificar identidad e inexistencia de la ruta antigua**

Run:

```bash
test -d /Users/user/proyectos/IA-Sin-Barreras/.git
test ! -e /Users/user/proyectoslovable/IA-Sin-Barreras
git -C /Users/user/proyectos/IA-Sin-Barreras log -1 --oneline
git -C /Users/user/proyectos/IA-Sin-Barreras remote get-url origin
rg -n "/Users/user/proyectoslovable/IA-Sin-Barreras" \
  /Users/user/IgoTech/scripts /Users/user/IgoTech/.claude \
  /Users/user/IgoTech/docs/portafolio/guard/projects.yml /Users/user/AGENDA-MAESTRO.md
```

Expected: repo nuevo válido, ruta vieja ausente, commit de diseño visible, remoto conservado y cero referencias operativas antiguas.

- [x] **Step 6: Commit selectivo de la reescritura central**

```bash
git -C /Users/user/IgoTech add \
  .claude/skills/igotech-crossrepo/fleet.repos README.md CLAUDE.md \
  docs/portafolio/README.md docs/portafolio/guard/projects.yml \
  scripts/pii_scan_portafolio.sh
git -C /Users/user/IgoTech commit -m "chore: migrar ruta de IA Sin Barreras"
```

### Task 3: Crear el contrato documental y el verificador de fundación

**Files:**
- Create: `/Users/user/proyectos/IA-Sin-Barreras/project.yml`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/AGENTS.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/CLAUDE.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/.env.example`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/.Codex/commands/inicio.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/.Codex/commands/cierre.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/memory/{MEMORY.md,session_handover.md,project_estado_real.md,reference_stack.md}`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/estrategia/posicionamiento.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/auditoria/{README.md,pendientes.md,CLAUDE-OUTBOX.md,_objetos-cerrados.md}`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/scripts/check_foundation.sh`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/tests/test_foundation.sh`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/README.md`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/.gitignore`

**Interfaces:**
- Consumes: posicionamiento aprobado y `agenda_key` de Task 1.
- Produces: `scripts/check_foundation.sh` con código de salida 0/1 y un `project.yml` consumible por `cierre_check.py`.

- [x] **Step 1: Escribir primero la prueba del verificador**

Crear `tests/test_foundation.sh` con casos en un directorio temporal: estructura completa devuelve 0; ausencia de `AGENTS.md` devuelve 1; `.env` no excluido devuelve 1; `CLAUDE-OUTBOX.md` ausente devuelve 1. La prueba debe copiar el script al fixture y ejecutar `bash` sin tocar el repo real.

- [x] **Step 2: Ejecutar la prueba y confirmar el fallo inicial**

Run:

```bash
bash tests/test_foundation.sh
```

Expected: FAIL porque `scripts/check_foundation.sh` aún no existe.

- [x] **Step 3: Implementar el verificador mínimo**

El script debe comprobar exactamente:

```bash
required=(AGENTS.md CLAUDE.md README.md DECISIONES-TECNICAS.md project.yml \
  memory/MEMORY.md memory/session_handover.md memory/project_estado_real.md \
  docs/auditoria/README.md docs/auditoria/pendientes.md \
  docs/auditoria/CLAUDE-OUTBOX.md .Codex/commands/inicio.md .Codex/commands/cierre.md)
```

Debe usar `git check-ignore -q .env`, `git check-ignore -q data/raw/example.json` y `git check-ignore -q data/transcripts/example.txt`; acumular errores legibles; terminar en 1 si existe alguno y en 0 con `foundation: OK` si no existe.

- [x] **Step 4: Crear los índices y manifiesto**

`project.yml` debe incluir:

```yaml
name: IA-Sin-Barreras
path: /Users/user/proyectos/IA-Sin-Barreras
agenda_key: "IA Sin Barreras — laboratorio público de IA aplicada"
line: marca-impacto
criticality: medium
session_handover: memory/session_handover.md
estado_real: memory/project_estado_real.md
audit_outbox: docs/auditoria/CLAUDE-OUTBOX.md
audit_ledger: docs/auditoria/pendientes.md
gates:
  - bash scripts/check_foundation.sh
  - npm run build
```

`AGENTS.md` enlaza spec, plan, posicionamiento, memoria, auditoría y operaciones. `CLAUDE.md` enlaza los mismos documentos y declara que Claude solo modifica `docs/auditoria/CLAUDE-OUTBOX.md`. Ninguno duplica el contenido enlazado. Crear también los cuatro archivos de auditoría con título, propósito y estado inicial `SIN_HALLAZGOS`; Task 4 añade y prueba el protocolo completo.

- [x] **Step 5: Crear memoria, comandos y tablero ejecutivo**

`README.md` debe mostrar: propósito, promesa editorial, estado actual `Fundación`, siguiente gate `Fase 0`, enlaces a documentos y comandos de build. `inicio.md` lee `project.yml`, `memory/session_handover.md`, `memory/project_estado_real.md`, auditoría abierta y la spec. `cierre.md` ejecuta gates, actualiza las dos memorias, registra máximo 3–4 líneas en Agenda, revisa auditoría y hace commit selectivo.

- [x] **Step 6: Endurecer exclusiones**

Añadir a `.gitignore`:

```gitignore
.env
.env.*
!.env.example
.codex/config.toml
data/raw/
data/audio/
data/video/
data/transcripts/
docs/fase-0/evidencias/crudo/
```

`.env.example` declara, sin valores, `YOUTUBE_API_KEY`, `OPENAI_API_KEY`, `ANTHROPIC_API_KEY` y `OBSIDIAN_VAULT_PATH`.

- [x] **Step 7: Ejecutar pruebas, build y guard**

Run:

```bash
bash tests/test_foundation.sh
bash scripts/check_foundation.sh
npm ci
npm run build
python3 /Users/user/IgoTech/scripts/cierre_check.py --repo /Users/user/proyectos/IA-Sin-Barreras
```

Expected: pruebas y verificador pasan, Vite compila y el guard no reporta P0 atribuible al nuevo contrato.

- [x] **Step 8: Commit**

```bash
git add AGENTS.md CLAUDE.md README.md DECISIONES-TECNICAS.md project.yml .env.example .gitignore \
  .Codex memory docs/estrategia scripts/check_foundation.sh tests/test_foundation.sh
git commit -m "chore: fundar operación de IA Sin Barreras"
```

### Task 4: Implementar el canal de auditoría Codex → Claude

**Files:**
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/docs/auditoria/README.md`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/docs/auditoria/pendientes.md`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/docs/auditoria/CLAUDE-OUTBOX.md`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/docs/auditoria/_objetos-cerrados.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/.claude/commands/auditar.md`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/tests/test_foundation.sh`

**Interfaces:**
- Consumes: `project.yml.audit_outbox` y `audit_ledger`.
- Produces: hallazgos `AUD-NNN` interpretables por `check_auditoria()` y objetos con estados del flujo aprobado.

- [x] **Step 1: Añadir pruebas de convención y propiedad**

La prueba debe exigir que `CLAUDE-OUTBOX.md` documente el encabezado exacto:

```markdown
## [YYYY-MM-DD HH:MM] AUD-001 alto — ruta/archivo.md:línea
```

y que `pendientes.md` documente los estados `APLICADO`, `DESCARTADO` y `AGENDADO`.

- [x] **Step 2: Ejecutar la prueba y confirmar el fallo**

Run: `bash tests/test_foundation.sh`

Expected: FAIL por ausencia de los archivos y convenciones.

- [x] **Step 3: Crear el protocolo y las bandejas**

`README.md` debe fijar el flujo `BORRADOR → EN_AUDITORIA → CORREGIDO | REFUTADO_CON_EVIDENCIA → APROBADO`, propiedad de archivos, evidencia mínima y prohibición de cierre silencioso. El outbox inicia con instrucciones y sin hallazgos inventados. El ledger contiene columnas `ID | severidad | estado | resolución | evidencia | fecha`.

- [x] **Step 4: Crear el comando del auditor**

`.claude/commands/auditar.md` ordena: leer objeto y fuentes; reproducir afirmaciones; escribir solo en `CLAUDE-OUTBOX.md`; asignar ID monotónico; citar `ruta:línea`; no reescribir el objeto; no marcar aprobación si queda un crítico/alto sin resolución.

- [x] **Step 5: Verificar el gate real**

Run:

```bash
bash tests/test_foundation.sh
python3 /Users/user/IgoTech/scripts/cierre_check.py --repo /Users/user/proyectos/IA-Sin-Barreras
```

Expected: canal presente y versionable; cero hallazgos críticos/altos sin estado.

- [x] **Step 6: Commit**

```bash
git add docs/auditoria .claude/commands/auditar.md tests/test_foundation.sh
git commit -m "feat: establecer auditoría independiente de Claude"
```

### Task 5: Conectar la operación Desktop, móvil y Cloud sin declarar éxitos falsos

> **Cerrada técnicamente:** las comprobaciones se ejecutaron; Desktop y Remote fueron confirmados por el responsable. Esa confirmación habilita únicamente el gate posterior de integración/publicación. Cloud sigue opcional y no hay integración, publicación ni Fase 0 ejecutadas.

**Files:**
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/operaciones/codex-desktop-mobile.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/operaciones/web-local.md`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/memory/project_estado_real.md`

**Interfaces:**
- Consumes: repo migrado, GitHub y misma cuenta/workspace en Desktop y móvil.
- Produces: verificación fechada con estados `VERIFICADO`, `NO_DISPONIBLE_POR_ROLLOUT` o `BLOQUEADO`, nunca una conexión inferida.

- [x] **Step 1: Documentar la web local conservada**

Mover las instrucciones técnicas útiles del README anterior a `docs/operaciones/web-local.md`: `npm ci`, `npm run dev`, `npm run build` y despliegue actual. No cambiar componentes ni estilos.

- [x] **Step 2: Crear el runbook de Codex**

Documentar las acciones exactas: abrir `/Users/user/proyectos/IA-Sin-Barreras` en Desktop; verificar `git remote -v`; en `Settings → Connections → Control this Mac or PC` revisar Remote; emparejar QR desde móvil con la misma cuenta/workspace; mantener Mac despierto y Desktop abierto; ejecutar desde móvil una lectura de `README.md`; verificar que no se envían `.env` ni crudos a Cloud.

- [x] **Step 3: Ejecutar la comprobación manual de Desktop**

Expected evidence: fecha, versión de la app, ruta visible y una captura o nota de lectura correcta del commit actual. Registrar `VERIFICADO` solo si la ruta abierta coincide exactamente.

- [x] **Step 4: Ejecutar la comprobación manual de Remote**

Si el control aparece, emparejar y pedir desde móvil `git status --short` en el repo; registrar el resultado sin secretos. Si no aparece, registrar `NO_DISPONIBLE_POR_ROLLOUT`, fecha y pantalla revisada. No sustituir Remote por una sincronización manual.

- [x] **Step 5: Verificar la ruta opcional de Cloud**

Confirmar que GitHub contiene el commit actual y que el entorno no depende de secretos para `npm run build`. Si Cloud no se configura en esta sesión, registrar `BLOQUEADO` con la acción exacta `conectar el repositorio GitHub desde Codex Cloud`; esto no bloquea Desktop ni Fase 0 local.

- [x] **Step 6: Commit**

```bash
git add docs/operaciones memory/project_estado_real.md README.md
git commit -m "docs: definir operación Codex desktop y móvil"
```

### Task 6: Cerrar técnicamente la fundación y preparar la validación humana

> **Cerrada:** sus pasos son históricos y no ordenan trabajo nuevo. El siguiente trabajo permitido es el gate externo de integración/publicación; no autoriza merge, push ni Fase 0 por sí mismo.

**Files:**
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/memory/session_handover.md`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/memory/project_estado_real.md`
- Modify: `/Users/user/AGENDA-MAESTRO.md`
- Audit: `/Users/user/proyectos/IA-Sin-Barreras/docs/auditoria/CLAUDE-OUTBOX.md`

**Interfaces:**
- Consumes: Tasks 1–5 verificadas.
- Produces: estado `FUNDACION_LISTA_PARA_VALIDACION_HUMANA` o lista explícita de gates pendientes; entrada preparada para el plan de Fase 0. `FUNDACION_COMPLETA` exige además Desktop/Remote verificados e integración aprobada.

- [x] **Step 1: Solicitar auditoría de la fundación a Claude**

Objeto: spec, este plan, `project.yml`, índices, exclusiones, migración y runbook. Claude escribe solo en su outbox.

- [x] **Step 2: Resolver hallazgos con evidencia**

Por cada `AUD-NNN` crítico/alto, añadir una fila en `pendientes.md` con uno de los tres estados válidos y la evidencia. Un hallazgo `AGENDADO` conserva responsable y fecha objetivo; no se llama aprobado al objeto si el riesgo invalida un criterio de aceptación.

- [x] **Step 3: Ejecutar la verificación final**

Run:

```bash
git status --short
bash tests/test_foundation.sh
bash scripts/check_foundation.sh
npm run build
python3 /Users/user/IgoTech/scripts/cierre_check.py --repo /Users/user/proyectos/IA-Sin-Barreras
git diff --check
```

Expected: árbol limpio antes de nuevos cambios o únicamente los archivos de cierre; tests/build verdes; cero P0; diff sin errores de whitespace.

- [x] **Step 4: Actualizar memoria y agenda**

`project_estado_real.md` distingue lo verificado de lo bloqueado. `session_handover.md` fija como
siguiente acción: no iniciar Fase 0; primero validar Desktop/Remote y luego integrar y decidir
publicación mediante `finishing-a-development-branch`. Sólo después se ejecuta
`docs/superpowers/plans/2026-08-31-fase-0-investigacion.md`. Agenda recibe 3–4 líneas máximo.

- [x] **Step 5: Commit selectivo y gate externo de integración**

```bash
git add docs/auditoria memory/session_handover.md memory/project_estado_real.md
git commit -m "docs: cerrar fundación y abrir fase 0"
```

Task 6 no hace merge ni push. Conservar `feature/fundacion-operativa` y el
worktree para revisión. Después de la validación humana, ejecutar
`superpowers:finishing-a-development-branch`: integrar la feature a `main`,
repetir los gates desde `/Users/user/proyectos/IA-Sin-Barreras` y sólo entonces
decidir si se publica. Antes de cualquier push a `main`, confirmar el efecto de
`.github/workflows/deploy.yml`, porque esa acción dispara el workflow de GitHub
Pages. Nunca empujar el `main` local suponiendo que contiene la feature.
