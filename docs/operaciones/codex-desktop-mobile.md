# Runbook — Codex Desktop, móvil (Remote) y Cloud

**Fuente de sincronización:** GitHub. No mantener copias manuales del proyecto.

**Ruta canónica que debe abrir Desktop:**
`/Users/user/proyectos/IA-Sin-Barreras`. Un worktree de tarea no sustituye esta
ruta para la comprobación de Desktop.

## Estados de evidencia

Usar únicamente estos estados:

- `VERIFICADO`: observación fechada y reproducible de la interfaz o comando
  requerido.
- `NO_DISPONIBLE_POR_ROLLOUT`: la opción no apareció en la pantalla revisada;
  registrar pantalla, fecha y versión.
- `BLOQUEADO`: falta una comprobación, acceso o configuración. Nunca deducir
  una conexión por trabajar desde Codex, por tener el remoto Git configurado o
  por disponer de otra sincronización.
- `CONFIRMADO_POR_RESPONSABLE`: el responsable confirmó la comprobación manual
  del gate, pero este repositorio no conserva la evidencia de interfaz. No
  sustituye `VERIFICADO` como evidencia reproducible ni autoriza merge, push,
  publicación o Fase 0; sólo satisface esa precondición del gate externo de
  integración/publicación.
- `NO_PUBLICAR_AUN`: decisión humana explícita de mantener el resultado local;
  conserva el gate de inspección antes de cualquier push y no equivale a falta
  de verificación técnica.

## 1. Desktop local

1. Abrir ChatGPT Desktop y seleccionar **Codex**.
2. Abrir exactamente `/Users/user/proyectos/IA-Sin-Barreras`, no sólo su
   worktree.
3. En el terminal integrado, ejecutar `git remote -v` y comprobar que apunta a
   `https://github.com/camilorinconp/IA-Sin-Barreras.git`.
4. Registrar la fecha, versión de la aplicación, ruta visible, rama y commit
   leídos desde ese proyecto. Adjuntar una captura o una nota de lectura del
   commit actual sin incluir secretos.
5. Registrar `VERIFICADO` sólo si la ruta visible coincide carácter por
   carácter con la ruta canónica.

La documentación oficial indica que los entornos locales y sus acciones se
configuran en Codex dentro de Desktop, y que la configuración compartible vive
en `.codex/` en la raíz del proyecto. No crear ni modificar esa configuración
sin una necesidad aprobada.

## 2. Remote desde móvil

1. En el host Mac, con ChatGPT Desktop abierto, ir a **Settings → Connections
   → Control this Mac or PC**.
2. Si el control aparece, elegir **Set up** o **Add**, aprobar lo que pida la
   aplicación y escanear el QR desde la aplicación móvil.
3. Confirmar en móvil la misma cuenta y workspace; completar MFA, SSO o passkey
   si aplica.
4. Mantener el Mac despierto, conectado y con Desktop abierto. El host aporta
   el repositorio, archivos, permisos y herramientas locales; móvil envía
   instrucciones y aprobaciones.
5. Desde móvil, abrir el proyecto del host y pedir primero una lectura de
   `README.md`. Guardar una nota o captura del resultado sin secretos.
6. Luego pedir `git status --short` en el repositorio y registrar la salida sin
   secretos.

Si **Control this Mac or PC** no aparece después de revisar esa pantalla,
registrar `NO_DISPONIBLE_POR_ROLLOUT` junto con fecha, versión y pantalla. Si
esa interfaz, el QR o la lectura móvil no se observaron, registrar `BLOQUEADO`;
no sustituir Remote por sincronización manual.

## 3. Codex Cloud (opcional)

Cloud crea un contenedor y hace checkout del repositorio en la rama o commit
seleccionado. Antes de usarlo:

1. Confirmar con `git ls-remote origin` que GitHub contiene el commit que se va
   a seleccionar.
2. Confirmar que `npm run build` funciona sin depender de secretos ni de un
   `.env` local.
3. Comprobar que `.env`, `data/raw/`, `data/audio/`, `data/video/`,
   `data/transcripts/` y `docs/fase-0/evidencias/crudo/` siguen ignorados y no
   están versionados. No configurarlos como variables o secretos de Cloud.
4. Conectar el repositorio GitHub desde Codex Cloud y seleccionar sólo una rama
   o commit que haya sido confirmado en GitHub.

Los secretos de Cloud son valores de entorno sólo disponibles para los scripts
de setup y se eliminan antes de la fase del agente. Esto no convierte archivos
locales ignorados en seguros para subir: el repositorio y la configuración de
Cloud deben seguir excluyendo secretos y crudos.

Si no se configura Cloud en la sesión, registrar `BLOQUEADO` con la acción
exacta: `conectar el repositorio GitHub desde Codex Cloud`. Eso no bloquea
Desktop ni la Fase 0 local.

## Registro de comprobación — 2026-08-31

| Área | Estado | Evidencia disponible | Acción para cerrar |
|---|---|---|---|
| Git local | `VERIFICADO` | `git remote -v` en el worktree de tarea mostró `origin` fetch/push hacia `https://github.com/camilorinconp/IA-Sin-Barreras.git`; HEAD local: `7e5756984f98f029497b145ee1d5d9bec90f4cd2`. | Repetir desde la ruta canónica al abrir Desktop. |
| Exclusiones para Cloud | `VERIFICADO` | `.gitignore` excluye `.env`, `.env.*`, datos crudos, audio, video, transcripciones y evidencia cruda. La comprobación exacta `git ls-files -- .env .env.local .env.example` devolvió sólo `.env.example`; `git ls-files -- data/raw data/audio data/video data/transcripts docs/fase-0/evidencias/crudo` no devolvió ninguna ruta. | Mantener esas exclusiones y no registrarlas en Cloud. |
| Desktop | `BLOQUEADO` | No se abrió la interfaz de Desktop ni se observó versión, ruta visible o lectura del commit desde la ruta canónica. | Abrir `/Users/user/proyectos/IA-Sin-Barreras` en Desktop y registrar versión, ruta y lectura del commit. |
| Remote móvil | `BLOQUEADO` | No se observó **Settings → Connections → Control this Mac or PC**, QR ni una lectura móvil de `README.md`; por eso no se puede afirmar rollout ausente. | Revisar esa pantalla, emparejar QR si aparece y ejecutar desde móvil la lectura de `README.md` y `git status --short`. |
| Cloud | `BLOQUEADO` | `git ls-remote origin` devolvió `main`/`HEAD` en `898caa1c47030f6d47e297bdb08c6396577ef8a9`, pero no publicó la rama local `feature/fundacion-operativa` ni su HEAD `7e5756984f98f029497b145ee1d5d9bec90f4cd2`; tampoco se observó un entorno Cloud configurado. | `conectar el repositorio GitHub desde Codex Cloud` después de publicar la rama o commit que se vaya a usar. |

## Registro de confirmación del responsable — 2026-09-01

| Área | Estado | Fuente de confirmación | Efecto y acción pendiente |
|---|---|---|---|
| Desktop | `CONFIRMADO_POR_RESPONSABLE` | Confirmación explícita del responsable de que completó la comprobación manual; esta sesión no observó ni archivó una interfaz. | La precondición de Desktop queda satisfecha sólo para abrir el gate externo de integración/publicación. Ejecutar `finishing-a-development-branch`; no implica merge, push ni publicación. |
| Remote móvil | `CONFIRMADO_POR_RESPONSABLE` | Confirmación explícita del responsable de que completó la comprobación manual; esta sesión no observó ni archivó Settings/Connections, QR o lectura móvil. | La precondición de Remote queda satisfecha sólo para abrir el gate externo de integración/publicación. Ejecutar `finishing-a-development-branch`; no implica merge, push ni publicación. |

## Registro de integración local — 2026-09-01

| Área | Estado | Evidencia | Decisión vigente |
|---|---|---|---|
| `main` local | `VERIFICADO` | Fast-forward `e2326ad..b863363`; rama de feature y worktree retirados; pruebas, checker, build y Cierre Guard verdes desde la ruta canónica. | Fundación integrada localmente. |
| Publicación | `NO_PUBLICAR_AUN` | `origin/main` no avanzó antes del merge; el `main` local quedó por delante y el workflow versionado despliega GitHub Pages ante un push. | No hacer push hasta inspeccionar `origin/main..main` y aprobar expresamente el lote y su efecto de publicación. |

## Fuentes oficiales consultadas

- [Codex local environments](https://learn.chatgpt.com/docs/environments/local-environment.md), consultada el 2026-08-31.
- [Codex Remote connections](https://learn.chatgpt.com/docs/remote-connections.md), consultada el 2026-08-31.
- [Codex Cloud environments](https://learn.chatgpt.com/docs/environments/cloud-environment.md), consultada el 2026-08-31.
