# IA Sin Barreras — Fundación operativa y Fase 0 de investigación

**Fecha:** 2026-08-31
**Estado:** FUNDACIÓN IMPLEMENTADA Y CERRADA TÉCNICAMENTE · Task 7 documental completada; alcance 5+5 por niveles aprobado por Camilo el 2026-09-02; extensión técnica del motor pendiente; integración/publicación aún sujetas a gate explícito
**Responsable:** Camilo Rincón
**Alcance:** fundación del proyecto + investigación profesional de referentes

> **Cierre de ejecución (2026-09-01):** el enrolamiento y la migración ya ocurrieron y no se deben
> reejecutar; los pasos y comandos correspondientes del plan son registro histórico. Desktop y Remote
> fueron confirmados por el responsable, lo cual sólo habilita el gate externo de integración/publicación.
> No hay integración, publicación ni Fase 0 ejecutadas o autorizadas por esa confirmación.

> **Actualización de alcance (2026-09-02):** la propuesta 3+3 de este documento queda como antecedente
> histórico. La decisión vigente es 5+5 con seis núcleos y cuatro satélites, definida en
> `docs/superpowers/specs/2026-09-02-fase-0-5x5-tiered-design.md` y materializada en
> `docs/fase-0/02-matriz-seleccion.md`.

---

## 1. Decisión estratégica

IA Sin Barreras no será un canal genérico de noticias, herramientas o promesas de monetización con
inteligencia artificial. Será un laboratorio público que identifica barreras concretas en comunidades y
organizaciones locales, construye soluciones con IA y publica evidencia honesta de sus resultados,
límites, costos y aprendizajes.

### Posicionamiento

> IA Sin Barreras demuestra cómo la inteligencia artificial puede resolver barreras reales de
> organizaciones y comunidades locales.

### Promesa editorial

> Menos promesas sobre IA. Más soluciones reales, construidas con organizaciones reales y resultados
> verificables.

### Filtro de iniciativas

Una iniciativa insignia debe cumplir simultáneamente cuatro condiciones:

1. Existe una barrera real.
2. Existe una comunidad u organización concreta afectada.
3. Es posible probar una solución.
4. Es posible medir un resultado.

Si falta alguna, el tema puede convertirse en contenido exploratorio, pero no en un proyecto insignia
de IA Sin Barreras.

---

## 2. Arquitectura de marca

```text
Camilo Rincón
voz, criterio, relaciones y confianza
        ↓
IA Sin Barreras
canal, comunidad y laboratorio público
        ↓
IgoTech
implementación profesional y casos empresariales
```

- **Camilo Rincón** es el líder visible que investiga, conecta actores y responde por el criterio.
- **IA Sin Barreras** convierte problemas reales en investigación, videos, talleres, pilotos y recursos.
- **IgoTech** convierte pilotos validados en soluciones profesionales sostenibles.

La monetización no será la promesa central. Será una consecuencia posible de la autoridad, la confianza
y la evidencia acumuladas.

### Prioridad estratégica

1. Construir autoridad y confianza personal.
2. Convertir esa autoridad en oportunidades para IgoTech.
3. Crear impacto educativo y comunidad.
4. Monetizar directamente el canal más adelante.

### Verticales de impacto

```text
IA Sin Barreras
├── Ciudadanía y gobierno
├── Salud accesible
├── Pequeñas organizaciones
└── Educación
```

Las cuatro verticales no se lanzan simultáneamente. El canal iniciará con un caso o temporada de foco
único; las demás forman el horizonte editorial.

---

## 3. Activos existentes y frontera entre proyectos

### Reutilizar

| Activo | Capacidad aprovechable | Frontera |
|---|---|---|
| `IA-Sin-Barreras` | Marca, repositorio GitHub y web previa | Se convierte en hub editorial y operativo |
| `youtube-analyzer` | Transcripción dual, análisis, síntesis y exportación | Sigue como motor reutilizable independiente |
| `GovTech` | Investigación sobre trazabilidad de presupuestos participativos | Fuente de casos; no se integra físicamente |
| `MVPAlcaldiLocal` | Copiloto público desplegado, RAG, datos y experiencia GovTech | Fuente de evidencia; no se integra físicamente |
| `IgoTech` | Casos reales, stack y capacidad de implementación | Empresa respaldada por la autoridad construida |
| `ObsidianCDG` | Saber personal y notas de aprendizaje | No se convierte en gestor operativo del proyecto |

### No hacer

- No fusionar repositorios.
- No anidar repositorios Git dentro de `IA-Sin-Barreras`.
- No copiar código de GovTech o MVPAlcaldiLocal al proyecto editorial.
- No convertir IgoTech en el mensaje principal del canal.
- No rediseñar la web antes de terminar la Fase 0.

---

## 4. Ubicación y topología de repositorios

La raíz canónica de proyectos es `/Users/user/proyectos/`, conforme a DT-041 de IgoTech.

### Movimiento inicial

```text
/Users/user/proyectoslovable/IA-Sin-Barreras
    → /Users/user/proyectos/IA-Sin-Barreras
```

El repositorio, historial y remoto GitHub se conservan. La migración será la primera tarea de
implementación y se ejecutará con el playbook uno-a-uno de IgoTech, no mediante arrastrar la carpeta.

### Topología objetivo

```text
/Users/user/proyectos/
├── IA-Sin-Barreras/
├── youtube-analyzer/
├── GovTech/                 # cuando le corresponda su migración independiente
├── MVPAlcaldiLocal/         # cuando le corresponda su migración independiente
├── otros repositorios independientes
└── archivo/
```

`youtube-analyzer` se migrará después en una sesión separada. Su árbol contiene cambios previos que
deben revisarse y cerrarse antes del movimiento. GovTech, MVPAlcaldiLocal y los demás repositorios no se
mueven como parte de este alcance.

No se dejarán symlinks permanentes desde rutas antiguas: una ruta obsoleta debe fallar visiblemente y
no seguir aceptando trabajo de manera silenciosa.

---

## 5. Estructura documental objetivo

```text
IA-Sin-Barreras/
├── .gitignore
├── project.yml
├── AGENTS.md
├── CLAUDE.md
├── README.md
├── READMEPROYECT.md              # insumo histórico no vigente
├── DECISIONES-TECNICAS.md
├── .env.example
├── .github/
│   └── workflows/deploy.yml       # push a main tiene efecto externo heredado
├── .claude/commands/
│   └── auditar.md
├── docs/
│   ├── estrategia/
│   ├── operaciones/
│   │   ├── web-local.md
│   │   └── codex-desktop-mobile.md
│   ├── fase-0/
│   │   ├── 00-metodologia.md
│   │   ├── 01-longlist-referentes.md
│   │   ├── 02-matriz-seleccion.md
│   │   ├── referentes/
│   │   ├── comparativas/
│   │   └── evidencias/
│   ├── canal/
│   ├── casos-impacto/
│   ├── marca/
│   ├── auditoria/
│   │   ├── README.md
│   │   ├── pendientes.md
│   │   ├── CLAUDE-OUTBOX.md
│   │   └── _objetos-cerrados.md
│   └── superpowers/
│       ├── specs/
│       └── plans/
├── memory/
│   ├── MEMORY.md
│   ├── session_handover.md
│   ├── project_estado_real.md
│   └── reference_stack.md
├── scripts/
│   └── check_foundation.sh
├── tests/
│   └── test_foundation.sh
├── src/                         # web existente; no se mueve en Fase 0
└── .Codex/commands/
    ├── inicio.md
    └── cierre.md
```

`AGENTS.md` será un índice puro para Codex y `CLAUDE.md` un índice operativo para Claude. El detalle
vivirá en `docs/` y `memory/`.

---

## 6. Gobernanza: Codex escribe, Claude audita

Este proyecto invierte deliberadamente el patrón de auditoría usado en otros repositorios del
portafolio.

```text
Codex
investiga → redacta → implementa → abre objeto de auditoría
                                      ↓
Claude
verifica evidencia → cuestiona → escribe CLAUDE-OUTBOX
                                      ↓
Codex
reproduce → corrige o refuta con evidencia
                                      ↓
Camilo
aprueba decisiones estratégicas
```

### Propiedad de archivos

- Codex es el autor principal del código y la documentación.
- Codex mantiene `docs/auditoria/pendientes.md`.
- Claude opera como auditor independiente y solo escribe en
  `docs/auditoria/CLAUDE-OUTBOX.md`.
- Claude no reescribe directamente el artefacto auditado.
- Codex no elimina ni cierra un hallazgo válido sin registrar la resolución y su evidencia.
- Camilo aprueba posicionamiento, referentes finales, arquitectura editorial y proyectos insignia.

### Estados de un artefacto investigativo

```text
BORRADOR → EN_AUDITORIA → CORREGIDO | REFUTADO_CON_EVIDENCIA → APROBADO
```

Un hallazgo crítico o alto bloquea `APROBADO`. Un hallazgo refutado debe conservar la reproducción o
fuente que demuestre la refutación.

---

## 7. Fase 0: objetivo y pregunta de cierre

### Objetivo

Investigar profesionalmente tres referentes de habla española y tres de habla inglesa para definir,
con evidencia, el posicionamiento, la arquitectura editorial, el sistema de producción y las prácticas
que IA Sin Barreras debe adoptar o rechazar.

Eloisa Wolf entra como candidata inicial, no como seleccionada automática.

### Pregunta de cierre

> ¿Qué debe copiar IA Sin Barreras, qué debe evitar y qué espacio de impacto todavía no ocupa ninguno
> de los seis referentes?

La Fase 0 no termina por cantidad de documentos sino cuando esa pregunta pueda responderse con fuentes
trazables y decisiones accionables.

---

## 8. Selección de referentes

### Longlist

La investigación comienza con 10–15 candidatos entre español e inglés. Los seis finales no necesitan
ser equivalentes: cada uno puede ser referente de una capacidad distinta.

### Matriz de selección

Cada candidato se evalúa en:

1. Autoridad construida.
2. Calidad y originalidad del contenido.
3. Uso profesional de formatos de YouTube.
4. Construcción de comunidad.
5. Integración con marca personal.
6. Impacto verificable fuera de YouTube.
7. Conexión entre contenido y proyectos empresariales.
8. Relevancia para IA Sin Barreras.
9. Consistencia histórica.
10. Valor educativo frente a promoción o tendencia pasajera.

La selección final incluirá tres canales en español y tres en inglés, con justificación explícita y
auditada.

---

## 9. Adquisición y análisis del contenido

### Nivel 1: inventario completo

Se recogerá el 100 % del catálogo público disponible de cada canal:

- ID y URL del video.
- Título y descripción.
- Fecha de publicación y duración.
- Visualizaciones, likes y comentarios disponibles.
- URL de miniatura.
- Tipo de contenido: largo, Short, directo, entrevista, podcast o serie.
- Playlists y organización temática.
- Frecuencia de publicación y evolución histórica.
- Enlaces externos y llamadas a la acción.

La ruta primaria será la YouTube Data API: `channels.list` entrega la playlist de publicaciones y
`playlistItems.list` permite enumerarla. La fecha de captura acompañará toda métrica, porque las cifras
cambian.

### Nivel 2: muestra profunda

Se analizarán 25–35 piezas por cada canal núcleo y 8–10 por cada satélite, entre 182 y 250 en total:

- Videos de mayor impacto histórico.
- Mejores resultados normalizados por antigüedad y tamaño del canal.
- Publicaciones recientes.
- Una representación de cada serie o formato relevante.
- Algunos videos de bajo desempeño.
- Piezas que conviertan audiencia en comunidad, evento, producto o servicio.

El muestreo debe quedar regenerable: cada selección registrará criterio, fecha y datos usados.

### Nivel 3: análisis estructural

Cada pieza seleccionada se evaluará en:

1. Problema y tema.
2. Promesa de título y miniatura.
3. Hook inicial.
4. Estructura narrativa.
5. Profundidad y evidencia.
6. Presentación y producción.
7. Llamada a la acción.
8. Relación con otros formatos, comunidad y modelo de negocio.

Se analizará una muestra de comentarios para detectar lenguaje de audiencia, preguntas abiertas,
fuentes de confianza o rechazo y solicitudes recurrentes.

---

## 10. Uso de `youtube-analyzer`

`youtube-analyzer` permanece como motor independiente. IA Sin Barreras consume sus resultados, no
duplica su implementación.

```text
IA-Sin-Barreras
    │ define referentes, criterios y muestra
    ▼
youtube-analyzer
    │ inventario + transcripción + análisis + síntesis
    ▼
IA-Sin-Barreras/docs/fase-0
    │ artefactos derivados con evidencia
    ▼
auditoría Claude → decisión Camilo
```

El motor existente ya tiene:

- subtítulos públicos como ruta rápida;
- Whisper como fallback;
- análisis estructurado;
- síntesis por dominio;
- exportación para NotebookLM.

La implementación determinará la extensión mínima necesaria para inventariar canales y soportar el
dominio de IA Sin Barreras. No se creará una plataforma multi-tenant: el proyecto sigue la política
cliente-primero de IgoTech y la Fase 0 es una necesidad interna validada por un solo proyecto.

---

## 11. Propiedad intelectual y datos

La API oficial de YouTube no permite descargar mediante `captions.download` los subtítulos de canales
ajenos: exige permiso para editar el video. Por ello:

- se usarán subtítulos públicamente accesibles cuando existan;
- Whisper será respaldo cuando el análisis aprobado lo requiera;
- no se descargarán videos si subtítulos o audio temporal son suficientes;
- las transcripciones completas de terceros no se publicarán ni versionarán;
- los archivos crudos permanecerán locales y excluidos de Git;
- el repositorio guardará análisis derivados, enlaces, citas breves y timestamps;
- cada conclusión conservará la fuente exacta que permite verificarla.

No se presentará contenido de terceros como propio ni se construirá un archivo redistribuible de sus
transcripciones.

---

## 12. Artefactos de Fase 0

```text
docs/fase-0/
├── 00-metodologia.md
├── 01-longlist-referentes.md
├── 02-matriz-seleccion.md
├── referentes/
│   ├── es-01/
│   ├── es-02/
│   ├── es-03/
│   ├── en-01/
│   ├── en-02/
│   └── en-03/
├── comparativas/
│   ├── posicionamiento.md
│   ├── formatos-y-series.md
│   ├── titulos-y-miniaturas.md
│   ├── comunidad-y-distribucion.md
│   └── modelo-operativo.md
├── evidencias/
├── youtube-capacidades-2026.md
└── conclusiones-para-ia-sin-barreras.md
```

Cada carpeta de referente contendrá como mínimo:

- identidad del canal y nombre canónico de la carpeta después de la selección;
- ficha del canal;
- inventario regenerable;
- criterio de muestreo;
- análisis de piezas;
- patrones observados;
- prácticas transferibles;
- prácticas que no deben copiarse;
- hallazgos de audiencia;
- estado y resultado de auditoría.

---

## 13. Integración Codex Desktop, móvil y cloud

### Fuente única

GitHub es la fuente de sincronización. No se mantienen copias manuales del proyecto.

### Codex Desktop

- Registrar `/Users/user/proyectos/IA-Sin-Barreras` como proyecto local después de la migración.
- Guardar configuración compartible en `.codex/` cuando corresponda.
- Definir acciones frecuentes para verificación y trabajo investigativo.
- Usar `AGENTS.md` como instrucción durable del repositorio.

### Aplicación móvil

- Usar Remote para controlar el mismo host Mac.
- Permitir iniciar o continuar chats, responder preguntas, aprobar acciones y revisar diffs y salidas.
- El host debe permanecer despierto, conectado, con ChatGPT Desktop abierto y en la misma cuenta y
  workspace.
- La activación se realiza desde `Settings → Connections → Control this Mac or PC` y emparejamiento QR.

### Codex Cloud

Es una ruta opcional para tareas que solo requieran el repositorio y dependencias declaradas. Se conecta
al mismo GitHub y trabaja sobre ramas o commits. No recibe `.env`, transcripciones crudas ni secretos.

```text
Mac / Codex Desktop ───┐
                       ├── GitHub: fuente única
Móvil / Remote ────────┤
                       └── Codex Cloud: ejecución opcional
```

---

## 14. Manejo de fallos y trazabilidad

| Situación | Comportamiento requerido |
|---|---|
| Canal no resuelve inequívocamente | Marcar `IDENTIDAD_NO_CONFIRMADA`; no inventar handle |
| Video privado, eliminado o restringido | Registrar ID, estado y fecha; no sustituir silenciosamente |
| No hay subtítulos públicos | Evaluar Whisper según prioridad; registrar el fallback |
| Falla Whisper | Marcar pieza incompleta y conservar causa; no producir análisis como si fuera total |
| Métrica no disponible | Guardar `null` con razón; nunca convertir ausencia en cero |
| Estadística cambia | Conservar fecha de captura y snapshot regenerable |
| Video duplicado o republicado | Deduplicar por ID y registrar relación editorial si aporta contexto |
| Cuota o error temporal | Reintento acotado y resumible; no perder el progreso confirmado |
| Modelo produce una afirmación sin fuente | Bloquearla en auditoría hasta enlazar evidencia o retirarla |
| Claude reporta hallazgo crítico/alto | Estado no puede avanzar a `APROBADO` |

---

## 15. Verificación y criterios de aceptación

### Fundación

La fundación está **implementada y cerrada técnicamente**: las Tasks 1–6 quedaron ejecutadas y su
trazabilidad vive en el plan y el ledger SDD. La confirmación del responsable sobre Desktop/Remote abre
solamente el gate de integración/publicación; antes de Fase 0 debe decidirse expresamente esa integración
con `finishing-a-development-branch`, sin merge ni push implícitos. Cloud permanece opcional.

- Repositorio en `/Users/user/proyectos/IA-Sin-Barreras`.
- Historial, rama y remoto conservados.
- Ruta antigua ausente y referencias operativas actualizadas.
- Build de la web existente sin regresión.
- Git limpio después del commit de migración.
- Proyecto visible en Codex Desktop.
- Disponibilidad de Remote verificada en la cuenta. Si está disponible, móvil emparejado y comprobado
  con una interacción de lectura; si no lo está, la dependencia de rollout queda registrada como
  bloqueo externo y no se declara una conexión inexistente.
- Secretos y crudos excluidos de Git.

### Investigación

- Longlist de 10–15 candidatos con identidad verificada.
- Diez referentes seleccionados con matriz y aprobación de Camilo: cinco en español, cinco en inglés,
  seis núcleos —incluida Eloísa Wolf— y cuatro satélites.
- Inventario contrastado contra el conteo público disponible de cada canal.
- Muestra profunda regenerable de 25–35 piezas por canal núcleo y dossier dirigido de 8–10 piezas por
  canal satélite con `contrast_question` no vacía, o excepción documentada cuando el catálogo sea menor.
- Comentarios por defecto sólo en núcleos; en satélites requieren una hipótesis explícita registrada.
- Toda conclusión importante enlazada a video, URL y timestamp o dato de inventario.
- Estadísticas con fecha de captura.
- Cero transcripciones completas de terceros en Git.
- Comparativas de seis núcleos, anexo de cuatro satélites y conclusión estratégica completas.
- Auditoría de Claude cerrada sin hallazgos críticos o altos pendientes.
- Aprobación final de Camilo antes de iniciar el diseño profesional del canal.

---

## 16. Fases posteriores fuera de alcance

### Fase 1 — Diseño profesional del canal

Identidad narrativa y visual, audiencias, pilares, series, playlists, formatos, relación YouTube–LinkedIn,
títulos, miniaturas, ritmo de producción, calendario y línea base de métricas.

### Fase 2 — Temporada piloto

Primera temporada corta, con foco único, bajo el concepto provisional “IA que resuelve barreras
locales”.

### Fase 3 — Proyecto insignia de impacto

Diagnóstico, codiseño, prototipo, prueba de campo, medición, documental y kit reutilizable con una
organización o comunidad. El caso “¿Qué pasó con lo que voté?” es candidato, no selección automática.

### Fase 4 — Comunidad y crecimiento

Talleres, encuentros, retos, alianzas, recursos abiertos, comunidad, eventual articulación con el
programa de Embajadores de Anthropic y conversión selectiva hacia proyectos de IgoTech.

Cada fase posterior tendrá su propia especificación y aprobación, basada en evidencia de la anterior.

---

## 17. Fuentes normativas y técnicas

- IgoTech DT-041: `/Users/user/IgoTech/DECISIONES-TECNICAS.md`.
- Ruta canónica: `/Users/user/IgoTech/docs/arquitectura/ruta-proyecto-nuevo.md`.
- Playbook de migración:
  `/Users/user/IgoTech/docs/portafolio/2026-07-11-playbook-migracion-proyectos.md`.
- YouTube Data API: <https://developers.google.com/youtube/v3/docs>.
- Descarga oficial de captions y requisito de permisos:
  <https://developers.google.com/youtube/v3/docs/captions/download>.
- Actualizaciones de funciones para creadores:
  <https://support.google.com/youtube/answer/9072033>.
- Claude Community Ambassadors: <https://claude.com/community/ambassadors>.
- Codex local environments: <https://learn.chatgpt.com/docs/environments/local-environment.md>.
- Codex Remote: <https://learn.chatgpt.com/docs/remote-connections.md>.
- Codex cloud environments: <https://learn.chatgpt.com/docs/environments/cloud-environment.md>.
