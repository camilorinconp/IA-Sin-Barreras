# Outbox de auditoría Claude

## Propósito y propiedad

Este es el único archivo de auditoría que Claude puede modificar. Claude registra aquí hallazgos independientes; no reescribe el objeto auditado, `pendientes.md` ni `_objetos-cerrados.md`.

## Cómo registrar un hallazgo

1. Lee el objeto y sus fuentes, y reproduce la afirmación antes de reportarla.
2. Toma el siguiente ID `AUD-NNN` monotónico y único.
3. Añade el encabezado, la afirmación, pasos reproducibles y evidencia o fuente.
4. Cita siempre la ubicación como `ruta/archivo.md:línea`.

Plantilla del encabezado (sustituye sus valores y retira los delimitadores de código al crear un hallazgo real):
`## [YYYY-MM-DD HH:MM] AUD-001 alto — ruta/archivo.md:línea`

Severidades válidas: `crítico`, `alto`, `medio`, `bajo`.

## Hallazgos

## [2026-09-01 10:00] AUD-001 alto — /Users/user/IgoTech/memory/session_handover.md:120

**Afirmación cuestionada.** El handover vigente de IgoTech ordena, como instrucción de siguiente acción, mover IA Sin Barreras desde `/Users/user/proyectoslovable` usando `SRC_ROOT=/Users/user/proyectoslovable` con `migrar-proyecto.sh`, cuando ese movimiento ya se ejecutó.

**Pasos de reproducción.**
1. `rg -n "IA Sin Barreras" /Users/user/IgoTech/memory/session_handover.md`.
2. Leer el bloque `### Handoffs resueltos y trabajo cerrado` (línea 35) y el bloque `## 🎯 SIGUIENTE ACCIÓN INMEDIATA` (línea 112).
3. Comprobar la ruta real del repositorio auditado.

**Resultado observado.** El mismo archivo sostiene los dos estados a la vez: `/Users/user/IgoTech/memory/session_handover.md:35-38` declara «IA Sin Barreras enrolado y migrado (`3edf113`, `81cf23c`, DT-061)» con ruta canónica `/Users/user/proyectos/IA-Sin-Barreras`, y `/Users/user/IgoTech/memory/session_handover.md:120-122` sigue instruyendo «Antes de mover IA Sin Barreras: abrir una sesión limpia y dedicada de DT-041; desde fuera del repo, usar `SRC_ROOT=/Users/user/proyectoslovable` para que `migrar-proyecto.sh` parta de su ruta actual». El repositorio auditado ya vive en `/Users/user/proyectos/IA-Sin-Barreras` (este mismo objeto se lee desde su worktree bajo esa raíz) y `/Users/user/IgoTech/docs/portafolio/README.md:98` registra `iasinbarreras` en `/Users/user/proyectos/IA-Sin-Barreras` con «ruta canónica migrada por DT-041».

**Evidencia o fuente.** `/Users/user/IgoTech/memory/session_handover.md:35`, `:120`, `:121`; `/Users/user/IgoTech/docs/portafolio/README.md:98`; `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:175-188` (Task 2, pasos que consumen ese `SRC_ROOT`).

**Impacto.** El handover es la instrucción de arranque de la próxima sesión de la matriz. Una sesión que lo obedezca literalmente ejecutaría el migrador contra una ruta de origen que ya no debe existir, con precondiciones destructivas (`test ! -e /Users/user/proyectos/IA-Sin-Barreras`, plan:165) que hoy fallan. En el mejor caso es un aborto ruidoso; en el peor, trabajo sobre un origen fantasma o restaurado a mano. La instrucción residual debe retirarse o reetiquetarse como histórica.

## [2026-09-01 10:05] AUD-002 alto — docs/operaciones/web-local.md:65

**Afirmación cuestionada.** El runbook de la web afirma que no hay evidencia de un destino de publicación activo y presenta la publicación como una acción manual y opcional (`npm run deploy`), omitiendo que el repositorio contiene un workflow de GitHub Actions que despliega a GitHub Pages automáticamente en cada push a `main`.

**Pasos de reproducción.**
1. Leer `docs/operaciones/web-local.md:30-32` y `:57-66`.
2. Listar `.github/` en el repositorio: existe `.github/workflows/deploy.yml`, versionado y no cubierto por ninguna regla de `.gitignore`.
3. Leer `.github/workflows/deploy.yml:4-7` y `:40-49`.

**Resultado observado.** `docs/operaciones/web-local.md:65-66` dice «No hay evidencia en este runbook de que Lovable, GitHub Pages o un dominio estén activos» y `:30-32` limita el riesgo a ejecutar `npm run deploy` a mano. Pero `.github/workflows/deploy.yml:1-10` declara «Deploy static content to Pages» con disparador `on: push: branches: ["main"]` más `workflow_dispatch`, y `:40-49` ejecuta `actions/configure-pages@v5`, `actions/upload-pages-artifact@v3` sobre `./dist` y `actions/deploy-pages@v4`. El runbook no menciona el workflow en ningún punto.

**Evidencia o fuente.** `.github/workflows/deploy.yml:4-7`, `:40-49`; `docs/operaciones/web-local.md:30-32`, `:65-66`; `package.json:9` (`"deploy": "gh-pages -d dist"`, la única vía que el runbook sí documenta).

**Impacto.** El runbook induce a creer que publicar requiere una decisión explícita. Con este workflow presente, cualquier push a `main` —incluido el que el plan ordena en Task 6 (`docs/superpowers/plans/2026-08-31-fundacion-operativa.md:485`)— dispara un intento de despliegue de producción sin gate documentado. No afirmo que GitHub Pages esté habilitado en la configuración del repositorio remoto: eso no es verificable desde el árbol y no lo verifiqué. El hallazgo es que el runbook declara ausencia de evidencia sin haber evaluado la evidencia que sí está versionada en el propio repositorio, y que existen dos rutas de publicación (Actions y `gh-pages`) que pueden pisarse entre sí.

## [2026-09-01 10:10] AUD-003 alto — docs/superpowers/plans/2026-08-31-fundacion-operativa.md:485

**Afirmación cuestionada.** El plan cierra la fundación con `git push origin main` y con la condición «No hacer push si el remoto o la rama no coinciden con los verificados en Task 2», asumiendo que el trabajo vive en `main`. La fundación se construyó en la rama `feature/fundacion-operativa` y el plan no contiene ningún paso de integración de esa rama hacia `main`.

**Pasos de reproducción.**
1. Leer `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:480-488`.
2. Buscar en el plan completo cualquier paso de merge, rebase, PR o integración de rama: no existe. Las únicas menciones de rama son la verificación previa a la migración (`:163`, rama `main` del repositorio de origen) y este push final.
3. Contrastar con la rama real donde viven los commits de la fundación.

**Resultado observado.** El plan salta de «commit» (`:483-484`) a `git push origin main` (`:485`) sin un paso que lleve los commits de la rama de trabajo a `main`. El propio objeto auditado documenta que la fundación no está en `main`: `docs/operaciones/codex-desktop-mobile.md:92` registra que «`git ls-remote origin` devolvió `main`/`HEAD` en `898caa1c47030f6d47e297bdb08c6396577ef8a9`, pero no publicó la rama local `feature/fundacion-operativa` ni su HEAD `7e5756984f98f029497b145ee1d5d9bec90f4cd2`», y `memory/project_estado_real.md:9` repite que «GitHub sólo expone `main`/`HEAD` en `898caa1`, no la rama de trabajo local». La rama activa de esta auditoría es `feature/fundacion-operativa`.

**Evidencia o fuente.** `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:480-488`, `:163`; `docs/operaciones/codex-desktop-mobile.md:92`; `memory/project_estado_real.md:9`; `/Users/user/IgoTech/docs/portafolio/README.md:98` («`main` ahead 2; push pendiente (Task 6)»), que además describe un `main` con 2 commits locales anteriores, distintos de los de la fundación.

**Impacto.** Ejecutado tal cual, `git push origin main` publicaría el `main` local —los 2 commits que la matriz ya registra como pendientes— y no la fundación, dejando el cierre de Task 6 declarado sobre contenido que no se publicó. Interactúa con AUD-002: el push a `main` es exactamente el disparador del workflow de Pages. El plan necesita un paso explícito de integración con criterio de aceptación verificable antes de cualquier push.

## [2026-09-01 10:15] AUD-004 medio — READMEPROYECT.md:1

**Afirmación cuestionada.** `READMEPROYECT.md` es un documento raíz de 175 líneas que expone un posicionamiento distinto del aprobado, sin encabezado de estado, sin fecha, sin autor y sin ninguna referencia desde los índices del proyecto.

**Pasos de reproducción.**
1. Leer `READMEPROYECT.md:1-5` y `:150-167`.
2. `rg -n "READMEPROYECT" .` excluyendo `node_modules/`: cero coincidencias fuera del propio archivo.
3. Contrastar con `docs/estrategia/posicionamiento.md` y con el árbol objetivo de la spec.

**Resultado observado.** El archivo se titula «Red-IA Sin Barreras: Hoja de Ruta para la Articulación de la Inteligencia Artificial en la Educación Básica y Media» (`READMEPROYECT.md:1`) y describe un programa nacional con MinEducación, MinTIC, Secretarías regionales, una «Plataforma Nacional de Colaboración Educativa», alianzas con universidades, MIT y Fedesoft, y una hoja de ruta a 7 años (`:145-167`). El posicionamiento aprobado dice otra cosa: «laboratorio público que identifica barreras concretas en comunidades y organizaciones locales» (`docs/estrategia/posicionamiento.md:5`), con filtro de iniciativa insignia de cuatro condiciones (`:21`). No hay enlace a `READMEPROYECT.md` desde `README.md:15-25`, `AGENTS.md`, `CLAUDE.md`, `memory/MEMORY.md` ni `project.yml:12-23`; tampoco aparece en el árbol documental objetivo `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md:143-180`. Ningún estado del flujo (`BORRADOR`, `EN_AUDITORIA`, …) aparece en el archivo.

**Evidencia o fuente.** `READMEPROYECT.md:1`, `:3-5`, `:38-41`, `:87`, `:145-167`; `docs/estrategia/posicionamiento.md:5`, `:21`; `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md:143-180`; `project.yml:12-23`.

**Impacto.** Un documento raíz sin estado ni dueño, que nombra a la marca como ejecutor de un programa ministerial, compite con la fuente de verdad estratégica y es el primer archivo que un lector externo abre por su nombre. O recibe estado explícito (`BORRADOR`/insumo histórico) y ubicación bajo `docs/`, o se declara fuera de alcance. No propongo borrarlo: puede ser un insumo legítimo; lo que no puede es quedar sin etiquetar.

## [2026-09-01 10:20] AUD-005 medio — .gitignore:33

**Afirmación cuestionada.** La exclusión de configuración de Codex está escrita como `.codex/config.toml` (minúscula), mientras el repositorio y su verificador usan el directorio `.Codex/`.

**Pasos de reproducción.**
1. Leer `.gitignore:33`.
2. Listar el directorio real: `.Codex/commands/inicio.md` y `.Codex/commands/cierre.md`.
3. Leer `scripts/check_foundation.sh:11` y `tests/test_foundation.sh:23`, `:39-40`.
4. Contrastar con la nomenclatura que usan la spec y el runbook.

**Resultado observado.** `.gitignore:33` excluye `.codex/config.toml`. El árbol usa `.Codex/`: `scripts/check_foundation.sh:11` exige `.Codex/commands/inicio.md` y `.Codex/commands/cierre.md`, y el fixture de prueba crea `"$fixture/.Codex/commands"` (`tests/test_foundation.sh:23`). En paralelo, la documentación normativa usa la forma en minúscula: la spec dice «Guardar configuración compartible en `.codex/` cuando corresponda» (`docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md:425`) y el runbook dice «la configuración compartible vive en `.codex/` en la raíz del proyecto» (`docs/operaciones/codex-desktop-mobile.md:36`). El árbol objetivo de la spec, en cambio, lista `.Codex/commands/` (`:177`).

**Evidencia o fuente.** `.gitignore:33`; `scripts/check_foundation.sh:11`; `tests/test_foundation.sh:23`, `:39-40`; `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md:177`, `:425`; `docs/operaciones/codex-desktop-mobile.md:36`.

**Limitación declarada.** No ejecuté `git check-ignore` en esta corrida (esta auditoría se hizo sin shell), y no pude leer `core.ignoreCase` del repositorio porque `.git/config` queda fuera del árbol accesible. Por tanto **no afirmo** que un `config.toml` escrito por Codex quedaría versionado: si `core.ignoreCase=true` —lo habitual en macOS— el patrón sí coincidiría. La comprobación pendiente y barata es `git check-ignore -v .Codex/config.toml`.

**Impacto.** La exclusión es la única barrera declarada contra versionar configuración local de Codex, y hoy su eficacia depende de una opción de Git no declarada ni verificada, que no viaja al clon de otro sistema de archivos (Linux, contenedor de Codex Cloud). El proyecto además arrastra dos grafías de la misma carpeta entre spec, runbook y árbol real, lo que hace que ninguna búsqueda literal encuentre todas las referencias.

## [2026-09-01 10:25] AUD-006 medio — /Users/user/IgoTech/docs/portafolio/README.md:70

**Afirmación cuestionada.** La fila de `IA-Sin-Barreras` en el índice de portafolio de IgoTech describe el proyecto como «— (sin `docs/`; pre-migración)» con documentación 🟡 Inicial y fuentes `README.md`, `src/`.

**Pasos de reproducción.**
1. `rg -n "IA-Sin-Barreras" /Users/user/IgoTech/docs/portafolio/README.md`.
2. Leer la fila 70 y la fila de remotos en `:98`.
3. Listar `docs/` en el repositorio auditado.

**Resultado observado.** `/Users/user/IgoTech/docs/portafolio/README.md:70` sigue diciendo «— (sin `docs/`; pre-migración)», mientras `:98` del mismo archivo ya registra `/Users/user/proyectos/IA-Sin-Barreras` con «ruta canónica migrada por DT-041». El repositorio tiene hoy `docs/estrategia/`, `docs/auditoria/` (4 archivos), `docs/operaciones/` (2 archivos) y `docs/superpowers/{specs,plans}`, además de `memory/` completa, `project.yml`, `DECISIONES-TECNICAS.md`, `scripts/check_foundation.sh` y `tests/test_foundation.sh`. El handover de IgoTech afirma que Task 6 «corrigió el descriptor residual del índice de portafolio» (`/Users/user/IgoTech/memory/session_handover.md:40-42`): esa corrección alcanzó la tabla de remotos (`:98`), no la fila de estado documental (`:70`).

**Evidencia o fuente.** `/Users/user/IgoTech/docs/portafolio/README.md:70`, `:98`; `/Users/user/IgoTech/memory/session_handover.md:40-42`; árbol real `docs/` del repositorio auditado; `project.yml:12-23` (índice de documentos críticos).

**Impacto.** El índice de portafolio es la vista que la matriz usa para decidir dónde falta documentación. Mantener «sin `docs/`; pre-migración» subrepresenta el estado y contradice a otra fila del mismo archivo. Refuerza AUD-001: hay al menos dos registros de IgoTech que siguen describiendo un estado pre-migración.

## [2026-09-01 10:30] AUD-007 bajo — AGENTS.md:17

**Afirmación cuestionada.** El plan exige que `AGENTS.md` enlace «spec, plan, posicionamiento, memoria, auditoría y operaciones»; los dos índices omiten por completo `docs/operaciones/`.

**Pasos de reproducción.**
1. Leer `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:301`.
2. Leer `AGENTS.md:1-25` y `CLAUDE.md:1-17` completos.
3. Buscar `docs/operaciones` en ambos.

**Resultado observado.** El plan dice: «`AGENTS.md` enlaza spec, plan, posicionamiento, memoria, auditoría y operaciones. `CLAUDE.md` enlaza los mismos documentos» (`plan:301`). `AGENTS.md` tiene una sección titulada «Auditoría y operación» (`AGENTS.md:17`) cuyos cinco enlaces son los tres archivos de auditoría y los dos comandos `.Codex` (`:19-23`); no enlaza `docs/operaciones/web-local.md` ni `docs/operaciones/codex-desktop-mobile.md`. `CLAUDE.md:5-15` tampoco los enlaza. `README.md:22-23` sí enlaza ambos, lo que confirma que existen y que la omisión es de los índices de agente. `project.yml:12-23` tampoco los lista en `critical_docs`.

**Evidencia o fuente.** `AGENTS.md:17-23`; `CLAUDE.md:5-15`; `README.md:22-23`; `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:301`, `:42`; `project.yml:12-23`.

**Impacto.** Bajo pero concreto: `AGENTS.md` es la instrucción durable que el runbook manda usar en Codex Desktop (`docs/operaciones/codex-desktop-mobile.md`, sección 1; spec `:426`). Un agente que cargue solo el índice no encuentra el runbook que define los estados `VERIFICADO`/`NO_DISPONIBLE_POR_ROLLOUT`/`BLOQUEADO` ni la operación de la web, que es justo donde vive la prohibición de publicar sin confirmar destino.

## [2026-09-01 10:35] AUD-008 bajo — docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md:143

**Afirmación cuestionada.** El árbol «Estructura documental objetivo» de la spec omite entregables que el plan crea y que hoy existen, por lo que no sirve como criterio de completitud.

**Pasos de reproducción.**
1. Leer el bloque de árbol `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md:143-180`.
2. Leer el mapa de archivos del plan `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:28-49`.
3. Diferenciar ambos conjuntos contra el árbol real.

**Resultado observado.** El árbol de la spec (`:144-180`) no incluye `project.yml`, `docs/operaciones/`, `tests/`, `.github/`, `.claude/commands/`, `.gitignore` ni `READMEPROYECT.md`. Todos existen y son entregables o activos vigentes: `project.yml` es el «Manifiesto verificable» enlazado desde `AGENTS.md:8` y el contrato que consume el guard (`plan:253`); `docs/operaciones/{web-local.md,codex-desktop-mobile.md}` y `tests/test_foundation.sh` están en el mapa de archivos del plan (`plan:42-44`); `.claude/commands/auditar.md` lo crea Task 4 (`plan:354`); `.github/workflows/deploy.yml` es un activo heredado versionado. La spec sí lista `scripts/` y `.Codex/commands/` (`:175-179`).

**Evidencia o fuente.** `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md:143-180`; `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:28-49`, `:237-249`, `:354`; `scripts/check_foundation.sh:8-11`.

**Impacto.** La spec es la fuente de verdad citada por `AGENTS.md:5` y `CLAUDE.md:5`. Un árbol objetivo incompleto no puede usarse para comprobar que la fundación está completa, y dos de las omisiones —`docs/operaciones/` y `.github/`— son precisamente las áreas de AUD-002 y AUD-007. Es documentación desactualizada respecto de su propio plan, no un defecto funcional.

---

## Constancia de auditoría — 2026-09-01

**Objeto auditado.** Fundación operativa de IA Sin Barreras, rama `feature/fundacion-operativa`, HEAD `bf12add`, según lo abierto por Task 6 Step 1 del plan (`docs/superpowers/plans/2026-08-31-fundacion-operativa.md:453-455`): especificación, plan de implementación, `project.yml`, índices (`AGENTS.md`, `CLAUDE.md`, `README.md`, `memory/MEMORY.md`), exclusiones (`.gitignore`), migración documentada y runbook (`docs/operaciones/`). Se incluyó contraste con los registros de IgoTech autorizados: `memory/session_handover.md`, `docs/portafolio/README.md`, `docs/portafolio/guard/projects.yml`, `.claude/skills/igotech-crossrepo/fleet.repos`, `scripts/pii_scan_portafolio.sh` y `DECISIONES-TECNICAS.md`.

**Método y límites.** Auditoría documental por lectura y búsqueda sobre el árbol de trabajo, sin ejecución de shell: no se corrieron `bash tests/test_foundation.sh`, `bash scripts/check_foundation.sh`, `npm run build`, `cierre_check.py`, `git check-ignore`, `git log` ni `git ls-remote` en esta corrida. Toda afirmación registrada arriba se sostiene en `ruta:línea` verificable; donde una comprobación requería shell, la limitación quedó declarada dentro del hallazgo (AUD-005). Los estados de rama y remoto citados provienen de los registros fechados del propio objeto (`docs/operaciones/codex-desktop-mobile.md:84-92`, `memory/project_estado_real.md:3-13`), no de una observación directa de esta corrida. Esta corrida releyó el objeto de forma independiente; los candidatos heredados de una corrida previa se confirmaron uno a uno contra el árbol actual y ninguno se registró sin reproducción propia.

**Refutaciones y comprobaciones que pasaron.** Se verificó y **no** se registra hallazgo por: (a) `scripts/pii_scan_portafolio.sh` ya no contiene la ruta antigua —`rg -n "proyectoslovable/IA-Sin-Barreras" /Users/user/IgoTech` devuelve una única coincidencia, `docs/portafolio/2026-07-24-barrido-pii-documentacion-codigo.md:131`, que el plan preserva expresamente como evidencia histórica fechada (`plan:206`); (b) el canal de auditoría cumple las convenciones que su prueba exige (`tests/test_foundation.sh:94-126`), incluida la plantilla de encabezado y los tres estados del ledger; (c) `check_foundation.sh` implementa exactamente la lista requerida por el plan y valida unicidad y monotonía de los IDs `AUD-NNN` (`scripts/check_foundation.sh:29-46`); (d) el registro de Desktop, Remote y Cloud no declara conexiones inexistentes: los tres siguen en `BLOQUEADO` con acción de cierre explícita.

**Estado de Desktop, Remote y Cloud.** Se mantienen **BLOQUEADO**. Esta auditoría no observó interfaz de Codex Desktop, no observó `Settings → Connections → Control this Mac or PC`, no observó emparejamiento por QR y no observó ninguna lectura ejecutada desde el móvil. Sin esa evidencia de interfaz no procede `VERIFICADO` ni `NO_DISPONIBLE_POR_ROLLOUT`.

**Veredicto.** **NO APROBADO.** Quedan tres hallazgos de severidad `alto` (AUD-001, AUD-002, AUD-003) sin resolución registrada en `docs/auditoria/pendientes.md`, que a esta fecha permanece en `SIN_HALLAZGOS`. Conforme a `.claude/commands/auditar.md:18` y a `docs/auditoria/README.md:13`, el auditor no marca ni recomienda `APROBADO` mientras exista un hallazgo crítico o alto sin estado `APLICADO`, `DESCARTADO` o `AGENDADO`. El objeto permanece en `EN_AUDITORIA`. **No se declara `FUNDACION_COMPLETA`**: además del gate de auditoría, el criterio de aceptación de fundación exige proyecto visible en Codex Desktop y verificación de Remote (`docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md:471-480`), hoy no cumplidos.

**Siguiente paso que corresponde a Codex.** Reproducir o refutar AUD-001 a AUD-008, registrar cada `alto` en el ledger con evidencia y fecha, y resolver AUD-002 y AUD-003 antes de cualquier push a `main`. La resolución no se escribe en este archivo.

*Hora de los encabezados registrada de forma nominal; la fecha de la corrida es 2026-09-01.*

---

# Segunda corrida — reauditoría enfocada de AUD-001 a AUD-008

## [2026-09-01 12:00] AUD-009 medio — docs/superpowers/plans/2026-08-31-fase-0-investigacion.md:829

**Afirmación cuestionada.** La resolución de AUD-003 registrada en el ledger afirma que «merge/push pasan al gate humano de `finishing-a-development-branch`» (`docs/auditoria/pendientes.md:21`). La corrección se aplicó únicamente a Task 6 del plan de fundación; el mismo `git push origin main` sin gate sobrevive intacto en el plan de Fase 0, que es el plan que la propia fundación designa como siguiente acción.

**Pasos de reproducción.**
1. Leer la corrección: `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:487-493` («Task 6 no hace merge ni push… Antes de cualquier push a `main`, confirmar el efecto de `.github/workflows/deploy.yml`… Nunca empujar el `main` local suponiendo que contiene la feature»).
2. Leer `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:478`, que fija como siguiente acción ejecutar `docs/superpowers/plans/2026-08-31-fase-0-investigacion.md`.
3. Leer el Step 6 de cierre de ese plan: `docs/superpowers/plans/2026-08-31-fase-0-investigacion.md:823-831`.
4. Buscar en ese plan cualquier salvaguarda equivalente: `rg -n "Pages|deploy|publicar|rama|branch|merge"` sobre el archivo devuelve **cero coincidencias**.

**Resultado observado.** `docs/superpowers/plans/2026-08-31-fase-0-investigacion.md:829-830` ordena literalmente `git -C /Users/user/proyectos/IA-Sin-Barreras push origin main` y `git -C /Users/user/proyectos/youtube-analyzer push origin main`, sin verificación previa de rama integrada, sin comprobación de que `main` contenga el trabajo y sin mención alguna del workflow de Pages. El plan de Fase 0 no contiene las palabras `Pages`, `deploy`, `publicar`, `rama`, `branch` ni `merge` en ninguna de sus líneas. Es exactamente la construcción que AUD-003 cuestionó, en el archivo al que apunta la corrección.

**Evidencia o fuente.** `docs/superpowers/plans/2026-08-31-fase-0-investigacion.md:823-831`, y ausencia total de coincidencias para el patrón anterior en ese archivo; `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:478`, `:487-493`; `docs/auditoria/pendientes.md:21`; `.github/workflows/deploy.yml:4-7`, `:40-49`; `docs/operaciones/web-local.md:59-65`.

**Impacto y criterio de severidad.** El riesgo corregido no desapareció: se mudó al siguiente plan de la cadena. Ejecutado tal cual, `push origin main` publicaría el `main` local —que la matriz sigue registrando **ahead 2** y sin la feature (`/Users/user/IgoTech/docs/portafolio/README.md:98`)— y dispararía el workflow de Pages, que es el efecto externo que el runbook corregido manda confirmar antes (`docs/operaciones/web-local.md:62-65`).

No lo registro como `alto` porque no pertenece al objeto que se está cerrando —la fundación— y su ejecución está separada por una fase completa y por el gate de aprobación humana de `FASE_0_LISTA_PARA_DECISION` (`plan de Fase 0:797`); no invalida ningún criterio de aceptación de fundación. No lo registro como `bajo` porque reintroduce, con efecto de publicación externa, el mismo modo de falla que motivó un `alto` ya aplicado. Si Codex considera que la Fase 0 arranca en la sesión siguiente, corresponde tratarlo como `alto`, porque entonces la distancia temporal que justifica `medio` desaparece.

## [2026-09-01 12:05] AUD-010 bajo — /Users/user/IgoTech/memory/session_handover.md:47

**Afirmación cuestionada.** Las correcciones de AUD-001 y AUD-006 dejaron en los mismos dos archivos de IgoTech una atribución residual: el push a `main` sigue declarado como «propiedad de **Task 6**», cuando el Task 6 corregido declara explícitamente que no hace merge ni push.

**Pasos de reproducción.**
1. Leer el DELTA corregido `/Users/user/IgoTech/memory/session_handover.md:6-13` y el bloque de siguiente acción `:121-127`, ambos correctos: «la matriz no ejecuta migración, merge ni push por su cuenta» y «Desktop/Remote y la integración a `main` siguen como gates externos».
2. Leer, en el mismo archivo, `/Users/user/IgoTech/memory/session_handover.md:44-51`.
3. Leer `/Users/user/IgoTech/docs/portafolio/README.md:98` y `:101-103`.
4. Contrastar con `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:487`.

**Resultado observado.** `/Users/user/IgoTech/memory/session_handover.md:46-48` sigue diciendo «`main` está **ahead 2**; el push queda pendiente y es propiedad de **Task 6**», y el mismo párrafo mantiene «siguiente acción: crear el contrato documental y verificador de fundación (**Task 3**)» dos líneas antes de narrar el cierre de Task 6 (`:49-51`). En paralelo, `/Users/user/IgoTech/docs/portafolio/README.md:98` conserva «push pendiente (Task 6)» y `:101-103` construye sobre eso una precondición de portafolio: «`IA-Sin-Barreras` tiene `main` ahead 2 y push pendiente de Task 6». El plan corregido dice lo contrario: «Task 6 no hace merge ni push» (`docs/superpowers/plans/2026-08-31-fundacion-operativa.md:487`).

**Evidencia o fuente.** `/Users/user/IgoTech/memory/session_handover.md:46-48`, `:49-51`, `:6-13`, `:121-127`; `/Users/user/IgoTech/docs/portafolio/README.md:98`, `:101-103`; `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:487-493`; `docs/auditoria/pendientes.md:19`, `:24`.

**Impacto.** Bajo y acotado: el bloque que `/inicio` prioriza ya prohíbe el push, así que no hay una orden ejecutable en conflicto. Lo que queda es un dueño inexistente para una acción con efecto externo —si alguien busca quién debe publicar esos 2 commits, dos registros de la matriz responden «Task 6», y Task 6 responde que no le corresponde— y una precondición de portafolio que cifra su cierre en un evento sin responsable asignado. Es la misma clase de residuo que AUD-001, sobrevivida a su propia corrección.

---

## Constancia de reauditoría enfocada — 2026-09-01

**Alcance.** Segunda corrida, independiente y sin subagentes, limitada a verificar si las resoluciones que `docs/auditoria/pendientes.md:19-26` declara `APLICADO` para AUD-001 a AUD-008 se sostienen en el árbol, y si alguna abre un riesgo nuevo. No es una reauditoría completa del objeto: no se re-examinaron áreas ajenas a esos ocho hallazgos.

**Resultado por hallazgo.**
- **AUD-001 (alto) — sostenido.** La orden residual desapareció. `/Users/user/IgoTech/memory/session_handover.md:125-127` ahora dice «IA Sin Barreras ya fue migrado por DT-041. No volver a ejecutar el migrador»; `rg` sobre el archivo no devuelve ninguna instrucción vigente con `SRC_ROOT=/Users/user/proyectoslovable`. La única mención de `proyectoslovable` está en el DELTA `:8-9`, etiquetada como hallazgo reproducido y corregido.
- **AUD-002 (alto) — sostenido.** `docs/operaciones/web-local.md:57-80` documenta el workflow versionado, su disparo automático en push a `main`, el efecto de publicación, el gate de confirmación previo, la segunda ruta `gh-pages` (`:74-75`) y la deuda `npm install` vs `npm ci` (`:67-69`). Coincide con `.github/workflows/deploy.yml:4-10` y `:36-49`. El runbook ya no declara ausencia de evidencia: declara qué no verificó (`:77-80`), que es la formulación correcta.
- **AUD-003 (alto) — sostenido en el objeto, con derivada registrada.** `docs/superpowers/plans/2026-08-31-fundacion-operativa.md:487-493` retira el push, conserva rama y worktree, remite a `finishing-a-development-branch` con repetición de gates desde la ruta canónica y advierte sobre Pages. La derivada no cubierta se registra como **AUD-009**.
- **AUD-004 (medio) — sostenido.** `READMEPROYECT.md:3-7` lleva el estado «INSUMO HISTÓRICO NO VIGENTE», remite a `docs/estrategia/posicionamiento.md` y niega expresamente autorización de programa nacional o compromisos con entidades públicas. El árbol de la spec lo incluye con el mismo descriptor (`spec:150`).
- **AUD-005 (medio) — sostenido y reforzado.** `.gitignore:34` añade la grafía exacta `.Codex/config.toml` junto a la anterior `:33`, de modo que la exclusión ya no depende de `core.ignoreCase`. El guard la exige (`scripts/check_foundation.sh:19-21`) y la prueba tiene fixture negativo dedicado, `unignored-codex-config` (`tests/test_foundation.sh:146-152`), que retira ese patrón y espera salida 1. La cobertura es portable a un sistema de archivos sensible a mayúsculas.
- **AUD-006 (medio) — sostenido.** `/Users/user/IgoTech/docs/portafolio/README.md:70` ya no dice «sin `docs/`; pre-migración»: apunta a `proyectos/IA-Sin-Barreras/docs/`, declara «🟡 Fundación técnica en auditoría; Desktop/Remote e integración pendientes» y cita `project.yml`, el handover y la spec como fuentes.
- **AUD-007 (bajo) — sostenido.** `AGENTS.md:22-23` y `CLAUDE.md:14-15` enlazan ambos runbooks, y `project.yml:24-25` los incorpora a `critical_docs`.
- **AUD-008 (bajo) — sostenido.** `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md:144-192` incorpora `.gitignore`, `project.yml`, `READMEPROYECT.md`, `.github/workflows/deploy.yml` (con la anotación «push a main tiene efecto externo heredado»), `.claude/commands/auditar.md`, `docs/operaciones/{web-local.md,codex-desktop-mobile.md}` y `tests/test_foundation.sh`. El árbol ya cubre el mapa de archivos del plan.

**Hallazgos nuevos.** Dos: **AUD-009** (`medio`) y **AUD-010** (`bajo`). Ninguno de severidad `crítico` ni `alto`. Ambos son derivadas de correcciones aplicadas, no defectos independientes: AUD-009 es alcance incompleto de la corrección de AUD-003 y AUD-010 es residuo de las de AUD-001 y AUD-006.

**Observaciones que no registro como hallazgo.** (a) `READMEPROYECT.md:7-8`: la línea de contenido sigue inmediatamente al bloque de cita sin línea en blanco, por lo que la continuación perezosa de Markdown absorbe «Introducción…» dentro del aviso de estado; es cosmético y no afecta la vigencia ni la visibilidad del estado. (b) `.gitignore:33-34` mantiene las dos grafías; la redundancia es inocua y es lo que da portabilidad. Ninguna de las dos justifica un ID.

**Método y limitaciones.** Verificación estática por lectura y búsqueda sobre el árbol de trabajo de `feature/fundacion-operativa` y sobre los dos archivos autorizados de IgoTech. **Sin shell y sin subagentes** en esta corrida: no se ejecutaron `bash tests/test_foundation.sh`, `bash scripts/check_foundation.sh`, `npm run build`, `cierre_check.py`, `git check-ignore`, `git log`, `git diff` ni `git ls-remote`. Consecuencias explícitas: el `RED`/`GREEN` que el ledger reporta para AUD-005 (`pendientes.md:23`) se verificó como **código de prueba presente y coherente**, no como ejecución observada; los commits de IgoTech citados (`dda761f`, `b193e6a`) no se verificaron, sólo el contenido resultante de los archivos; y el estado de rama y remoto proviene de los registros fechados del objeto y de la matriz, no de observación directa. No se abrió ninguna interfaz ni se contactó ningún servicio externo.

**Estado de Desktop, Remote y Cloud.** Siguen **BLOQUEADO**. Esta corrida no observó la interfaz de Codex Desktop, no observó `Settings → Connections`, no observó emparejamiento por QR y no observó ninguna lectura ejecutada desde el móvil. Sin esa evidencia no procede `VERIFICADO` ni `NO_DISPONIBLE_POR_ROLLOUT`.

**Veredicto.** Los tres hallazgos `alto` de la primera corrida (AUD-001, AUD-002, AUD-003) tienen resolución registrada como `APLICADO` y verificable en el árbol; los cinco `medio`/`bajo` también. Con eso, el gate de `.claude/commands/auditar.md:18` deja de estar incumplido por severidad. Reconozco que el estado técnico objetivo alcanzable es **`FUNDACION_LISTA_PARA_VALIDACION_HUMANA`**: no queda riesgo técnico dentro del objeto que lo invalide, y AUD-009 y AUD-010 no son `alto` ni tocan un criterio de aceptación de fundación.

**No se declara `FUNDACION_COMPLETA`**, y esta constancia no la habilita. Faltan, como gates externos ajenos a la auditoría: proyecto visible en Codex Desktop y disponibilidad de Remote verificada con evidencia de interfaz (`docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md:489-492`), y la integración de `feature/fundacion-operativa` a `main` con la decisión de publicación asociada. Merge y push siguen fuera del alcance de Codex en este plan.

**Siguiente paso que corresponde a Codex.** Reproducir o refutar AUD-009 y AUD-010 y registrarlos en el ledger. AUD-009 conviene resolverlo antes de que la Fase 0 llegue a su Step 6, no después. La resolución no se escribe en este archivo.

*Horas de encabezado nominales; fecha real de la corrida, 2026-09-01. Corrida sin subagentes.*

---

# Tercera corrida — verificación enfocada de AUD-009 y AUD-010

## Constancia de auditoría enfocada — 2026-09-01

**Alcance.** Tercera corrida, independiente. Se limita a comprobar si las resoluciones que
`docs/auditoria/pendientes.md:27-28` declara `APLICADO` para **AUD-009** y **AUD-010** se sostienen en el
árbol, si abren riesgo nuevo, si Desktop/Remote/Cloud siguen `BLOQUEADO` y si algún archivo declara
`FUNDACION_COMPLETA`. Objetos leídos: `docs/superpowers/plans/2026-08-31-fase-0-investigacion.md`,
`docs/superpowers/plans/2026-08-31-fundacion-operativa.md`, `docs/auditoria/pendientes.md`,
`docs/operaciones/web-local.md`, `.github/workflows/deploy.yml`,
`/Users/user/IgoTech/memory/session_handover.md` y `/Users/user/IgoTech/docs/portafolio/README.md`; como
contraste, `memory/project_estado_real.md` y `docs/operaciones/codex-desktop-mobile.md`. No es una
reauditoría del objeto completo ni de AUD-001 a AUD-008.

**Resultado por hallazgo.**

- **AUD-009 (medio) — sostenido.** El `push origin main` desapareció del cierre de Fase 0. El Step 6 se
  retituló «Actualizar memoria, agenda y commits selectivos; aplicar gate externo de integración»
  (`docs/superpowers/plans/2026-08-31-fase-0-investigacion.md:823`) y su bloque ejecutable conserva sólo
  `git add` y `git commit` sobre `docs/auditoria`, `memory/project_estado_real.md` y
  `memory/session_handover.md` (`:826-828`). El texto que sigue cierra las tres brechas que motivaron el
  hallazgo: «Este plan no autoriza `merge` ni `push`» (`:831`), delegación explícita a
  `superpowers:finishing-a-development-branch` con «confirmar qué rama contiene el trabajo de cada repo,
  repetir sus gates desde la ruta canónica y elegir explícitamente la opción de integración»
  (`:831-833`), y el efecto externo declarado: «Antes de publicar `main` de IA Sin Barreras, confirmar
  además el efecto de `.github/workflows/deploy.yml`, porque ese push dispara GitHub Pages» (`:833-835`).
  Búsqueda de control sobre todo el repositorio, excluyendo `node_modules/`, para `push origin`: las
  únicas coincidencias vivas están en este outbox como cita histórica; ningún plan la contiene ya. El
  `push origin main` de `youtube-analyzer` también se retiró.
- **AUD-010 (bajo) — sostenido.** La atribución fantasma desapareció de los dos archivos de IgoTech.
  `/Users/user/IgoTech/memory/session_handover.md:46-47` dice ahora «`main` está **ahead 2**; la
  integración/publicación queda pendiente bajo gate externo, sin ejecución asignada a **Task 6**», y
  `:49-52` narra el cierre de Task 6 sin reanunciar Task 3 como siguiente acción: registra que «retiró
  atribuciones obsoletas de publicación tras la auditoría independiente; cambios docs-only, guard de
  matriz verde y sin push». `/Users/user/IgoTech/docs/portafolio/README.md:98` sustituyó «push pendiente
  (Task 6)» por «integración/publicación pendiente bajo gate externo», y la precondición de portafolio
  `:101-104` se reescribió en los mismos términos. Con eso el dueño deja de ser una tarea que se declara
  no responsable y pasa a ser una clase de dueño real —decisión humana bajo gate externo—, que es lo que
  el hallazgo pedía. Búsqueda de control por `Task 6` y `ahead 2` sobre ambos archivos: ninguna
  coincidencia reasigna la publicación a Task 6.

**Coherencia cruzada verificada.** El gate que ambos planes invocan describe el mismo efecto externo real:
`.github/workflows/deploy.yml:4-7` dispara en `push` a `main` más `workflow_dispatch`, y `:36-49` corre
`npm install`, `npm run build`, `actions/configure-pages@v5`, `actions/upload-pages-artifact@v3` sobre
`./dist` y `actions/deploy-pages@v4`. `docs/operaciones/web-local.md:59-69` lo describe sin desviación,
incluida la deuda `npm install` frente a `npm ci`, y `:74-75` conserva la segunda ruta `gh-pages`.
`docs/superpowers/plans/2026-08-31-fundacion-operativa.md:487-493` y
`docs/superpowers/plans/2026-08-31-fase-0-investigacion.md:831-835` dicen ahora lo mismo sobre publicación.
No hay dos planes en conflicto sobre quién publica.

**Riesgo nuevo: ninguno.** No reproduje ningún riesgo nuevo introducido por estas dos correcciones. Lo
declaro explícitamente: **no hay hallazgo nuevo en esta corrida** y no se asigna ningún `AUD-NNN`; el
último ID sigue siendo `AUD-010`.

**Observaciones que no registro como hallazgo.** (a) El Step 6 de Fase 0 ya no incluye `add`/`commit` para
`youtube-analyzer`. Comprobé que no es una brecha: ese repositorio commitea por tarea
(`docs/superpowers/plans/2026-08-31-fase-0-investigacion.md:218-219`, `:292-293`, `:399-400`, `:516-517`,
`:568-569`) bajo la regla de commits selectivos del propio plan (`:88`), de modo que el cierre no deja
trabajo del motor sin confirmar. (b) `/Users/user/IgoTech/docs/portafolio/README.md:103-104` mantiene como
condición del ancla canónica que «IA Sin Barreras publique esos 2 commits»; es una condición futura
correctamente atribuida al gate externo en la misma frase (`:102`), no un dueño fantasma. Ninguna de las
dos justifica un ID.

**Método y limitaciones.** Verificación estática por lectura y búsqueda sobre el árbol de trabajo de
`feature/fundacion-operativa` y sobre los dos archivos autorizados de IgoTech. **Corrida real de Claude
Code, sin subagentes y sin shell**; sólo se usaron lectura, glob, búsqueda y la edición de este archivo.
No se ejecutaron `bash tests/test_foundation.sh`, `bash scripts/check_foundation.sh`, `npm run build`,
`cierre_check.py`, `git check-ignore`, `git log`, `git diff` ni `git ls-remote`, y no se contactó ningún
servicio externo. Consecuencias explícitas: los extremos del ledger que afirman ejecución —«sin merge/push
ejecutado» (`docs/auditoria/pendientes.md:27`) y «commit selectivo y guard indicados en el reporte»
(`:28`)— **no se verificaron**: lo verificado es el contenido resultante de los archivos, no la ausencia de
un push ni el resultado de un guard. Los commits de IgoTech citados en el ledger no se verificaron. El
estado de rama y remoto proviene de los registros fechados del objeto
(`docs/operaciones/codex-desktop-mobile.md:88-92`, `memory/project_estado_real.md:8-9`) y de la matriz, no
de observación directa de esta corrida.

**Estado de Desktop, Remote y Cloud.** Siguen **BLOQUEADO**, y así consta en el árbol:
`docs/operaciones/codex-desktop-mobile.md:90` (Desktop), `:91` (Remote móvil), `:92` (Cloud) y
`memory/project_estado_real.md:8-9`. Esta corrida no observó la interfaz de Codex Desktop, no observó
`Settings → Connections`, no observó emparejamiento por QR y no observó ninguna lectura ejecutada desde el
móvil. Sin esa evidencia de interfaz no procede `VERIFICADO` ni `NO_DISPONIBLE_POR_ROLLOUT`.

**Veredicto técnico.** Las resoluciones de **AUD-009 y AUD-010 se sostienen**. Con AUD-001 a AUD-008 ya
verificados en la segunda corrida y sin riesgo nuevo en ésta, no queda hallazgo `crítico` ni `alto` sin
resolución registrada, de modo que el gate de `.claude/commands/auditar.md:18` no está incumplido por
severidad. Reconozco como estado máximo **`FUNDACION_LISTA_PARA_VALIDACION_HUMANA`**.

**No se declara `FUNDACION_COMPLETA`**, y esta constancia no la habilita. Búsqueda sobre el repositorio,
excluyendo `node_modules/`: la única mención viva de `FUNDACION_COMPLETA` fuera de este outbox es
condicional y correcta —«`FUNDACION_COMPLETA` exige además Desktop/Remote verificados e integración
aprobada» (`docs/superpowers/plans/2026-08-31-fundacion-operativa.md:451`)—; ningún archivo la declara
alcanzada. **Gates externos que faltan**, todos ajenos a la auditoría: (1) proyecto visible en Codex
Desktop con evidencia de interfaz; (2) disponibilidad de Remote móvil comprobada en pantalla; (3) Cloud
conectado o su bloqueo cerrado; (4) validación humana de la fundación; (5) integración de
`feature/fundacion-operativa` a `main` vía `finishing-a-development-branch` con repetición de gates desde
la ruta canónica; (6) decisión explícita de publicación, sabiendo que el push a `main` dispara el workflow
de Pages. Merge y push siguen fuera del alcance de Codex en este plan.

**Siguiente paso que corresponde a Codex.** Ninguno derivado de esta corrida: no hay hallazgo nuevo que
reproducir ni refutar. Lo que sigue es humano —los seis gates de arriba—, y su resolución no se escribe en
este archivo.

*Horas de encabezado nominales; fecha real de la corrida, 2026-09-01. Corrida real de Claude Code, sin
subagentes y sin shell.*
