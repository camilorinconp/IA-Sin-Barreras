# IA Sin Barreras — Fase 0: alcance 5+5 tiered (seis núcleos + cuatro satélites)

**Fecha:** 2026-09-02
**Estado:** `APROBADO`
**Responsable:** Camilo Rincón
**Alcance:** amplía y sustituye la sección "Selección de referentes" (§8) y las secciones §9 y §12 de
`docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md` para la investigación de Fase 0. No
modifica la fundación técnica (§§1–6, 11, 13–17 de esa spec), que permanece vigente sin cambios.

## 1. Decisión aprobada

Texto literal de aprobación de Camilo (2026-09-02):

> Apruebo el alcance Fase 0 de 5+5 con seis núcleos y cuatro satélites, incluyendo a Eloísa Wolf
> como núcleo especializado.

Esta aprobación adopta el **modelo B** recomendado en
`.superpowers/sdd/2026-08-31-fase-0-investigacion/scope-3x3-vs-5x5-report.md` (2026-09-01): diez
referentes identificados —cinco en español y cinco en inglés— organizados en dos niveles de
evidencia, no diez estudios homogéneos de 25–35 piezas.

## 2. Contexto: qué sustituye esta decisión

El alcance original de Fase 0 (`docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md`,
§§7–8, y `docs/superpowers/plans/2026-08-31-fase-0-investigacion.md`, Global Constraints y Task 7)
fijaba una selección final de **3 canales en español y 3 en inglés**, con Eloísa Wolf como candidata
no automática, y una muestra uniforme de 25–35 piezas por canal para seis referentes en total
(150–210 piezas).

Task 7 del plan ejecutó ese alcance 3+3 y produjo la propuesta documentada en
`docs/fase-0/00-metodologia.md`, `01-longlist-referentes.md`, `02-matriz-seleccion.md` y
`03-ledger-evidencia-puntajes.md`, con doce candidatos identity-confirmados (seis ES, seis EN). Esa
propuesta permanece **como registro histórico** de lo ya ejecutado y auditado (`AUD-020` a
`AUD-022`); al momento de esta spec, esos cuatro documentos y `docs/fase-0/evidencias/manifest.json`
están en revisión 2 de Task 7 (`EN_AUDITORIA`, propuesta interna aún `es-dotcsv, es-midudev,
es-quantumfracture, en-kurzgesagt, en-the-futur, en-statquest`). Esta spec **no edita** esos cinco
archivos: son propiedad de Codex bajo la gobernanza de `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md`
§6, y su actualización para reflejar el 5+5 tiered queda como trabajo pendiente posterior a esta
aprobación, ejecutado por Codex.

Esta spec registra la decisión de alcance que las Tasks 8–12 del plan (numeración posterior a la
inserción de la Task 8 de motor, ver §5) deben seguir a partir de ahora.

## 3. Selección aprobada: diez `reference_id`, dos niveles

La selección usa las doce identidades ya verificadas en Task 7 (`docs/fase-0/01-longlist-referentes.md`).
El puntaje de la matriz (`docs/fase-0/02-matriz-seleccion.md`) es una señal de partida, no una regla
que sustituya la complementariedad de capacidades.

| Idioma | `reference_id` | Puntaje Task 7 | Nivel | Rol que se estudia para IA Sin Barreras |
| --- | --- | ---: | --- | --- |
| Español | `es-dotcsv` | 78 | Núcleo | Explicar IA compleja con narrativa visual, claridad y rigor. |
| Español | `es-midudev` | 83 | Núcleo | Aprender haciendo, comunidad y recursos que mueven a acción. |
| Español | `es-eloisa-wolf` | 69 | Núcleo especializado | Arquitectura de canal, marca experta y conexión responsable contenido–negocio; **delimitar** tácticas de venta/growth hacking. |
| Español | `es-quantumfracture` | 77 | Satélite | Ensayo científico, producción y conversación pública frente a desinformación. |
| Español | `es-la-hiperactina` | 72 | Satélite | Comunicación clara y prudente en salud/ciencia; estándar transferible a servicios locales sensibles. |
| Inglés | `en-kurzgesagt` | 89 | Núcleo | Investigación, guion, visualización y transparencia de fuentes. |
| Inglés | `en-the-futur` | 84 | Núcleo especializado | Puente entre educación, marca personal, comunidad y empresa; **delimitar** comercialización. |
| Inglés | `en-statquest` | 80 | Núcleo | Pedagogía visual: descomponer conceptos técnicos sin excluir al decisor no técnico. |
| Inglés | `en-matt-wolfe` | 78 | Satélite | Arquitectura canal–curaduría–newsletter–producto y sus límites comerciales. |
| Inglés | `en-coldfusion` | 72 | Satélite | Documental tecnológico/empresarial para contexto, ritmo y series largas. |

**Núcleos (6):** `es-dotcsv`, `es-midudev`, `es-eloisa-wolf`, `en-kurzgesagt`, `en-the-futur`,
`en-statquest`.

**Satélites (4):** `es-quantumfracture`, `es-la-hiperactina`, `en-matt-wolfe`, `en-coldfusion`.

### 3.1 Exclusiones explícitas (sin cambio frente al informe de alcance)

- `es-cdeciencia` (70): se solapa con el rol de contexto/ensayo de `es-quantumfracture`, que aporta
  conexión más directa con conversación pública y desinformación.
- `en-ai-explained` (67): útil como contraste de actualidad de modelos, pero su valor distintivo para
  organizaciones locales y ciudadanía es menor que el de pedagogía, investigación, documental y
  arquitectura de marca/empresa cubierto por los diez elegidos.

Es una decisión de cobertura funcional, no un juicio de calidad global de los canales excluidos.

### 3.2 Eloísa Wolf como núcleo especializado — por qué no contradice su puntaje

Eloísa Wolf pasó de 82 a 69 puntos tras la recalibración de evidencia externa en `AUD-021/H2`
(`docs/fase-0/03-ledger-evidencia-puntajes.md`), y dejó de ser finalista automática bajo el modelo
3+3. Su inclusión como núcleo en el 5+5 tiered es una **decisión explícita de Camilo**, no una
corrección del puntaje: se estudia como especialista delimitada de arquitectura YouTube–negocio y
marca experta, y su tratamiento editorial (comercialización, ventas, growth hacking) queda sujeto a
la regla de adaptar/delimitar/descartar de `docs/fase-0/00-metodologia.md#regla-de-adaptación-y-descarte-de-tácticas-comerciales`.
Su puntaje de 69/100 sigue siendo un límite metodológico que evita convertirla en el patrón editorial
rector del canal.

## 4. Tratamiento diferenciado por nivel

| | Núcleo (6) | Satélite (4) |
| --- | --- | --- |
| Inventario | Completo | Completo |
| Muestra | Profunda, 25–35 piezas, regenerable desde manifiesto | Dossier dirigido, 8–10 piezas, regenerable desde manifiesto |
| Selección de piezas | Estratos existentes (`top_views`, `recent`, `velocity`, `low_performance`, `editorial`) | Misma lógica de estratos, acotada al tamaño del dossier, guiada por una pregunta de contraste explícita |
| Comentarios | Sí, por defecto (5 alto impacto, 3 recientes, 2 conversión) | No, por defecto; sólo si una hipótesis explícita lo justifica y queda registrada |
| Análisis por pieza | `analisis/<video-id>.md` (esquema de diez claves existente) | `analisis/<video-id>.md` (mismo esquema) |
| Síntesis por canal | `audiencia.md` + `patrones.md` | `contraste.md`: responde la pregunta de contraste con evidencia de 3+ piezas cuando el catálogo lo permita; se marca explícitamente como evidencia de contraste, no representación exhaustiva del canal |
| Comparativa final | Columna propia en las cinco tablas de comparación (`docs/fase-0/comparativas/`) | Anexo dedicado (`anexo-satelites.md`) que confirma, matiza o refuta la comparativa de núcleos |

### 4.1 Preguntas de contraste (fijas, una por satélite)

| `reference_id` | Pregunta de contraste |
| --- | --- |
| `es-quantumfracture` | ¿Qué mecanismos hacen que una explicación de un asunto público complejo conserve rigor y narrativa? |
| `es-la-hiperactina` | ¿Qué cambia cuando la explicación debe ser especialmente prudente por su posible impacto en salud/servicios sensibles? |
| `en-matt-wolfe` | ¿Qué arquitectura canal–producto puede adaptarse éticamente y qué tácticas deben quedar fuera? |
| `en-coldfusion` | ¿Qué elementos de estructura documental hacen entendible un caso tecnológico/organizacional de mayor duración? |

Estas preguntas son fijas para esta Fase 0; ampliarlas o sustituirlas requiere una nueva aprobación de
Camilo, no una decisión unilateral de ejecución.

## 5. Extensión del motor requerida (TDD, sin implementar en esta spec)

`sample_selector.py` valida hoy `25 <= target_size <= 35` sin distinguir nivel, y ni `phase0_cli.py`
ni el manifiesto conocen un concepto de `tier`. Antes de ejecutar inventario o muestra masiva de los
diez referentes, el motor debe extenderse mediante TDD para soportar:

- `select_sample(inventory, as_of, target_size=30, editorial_labels=None, tier="core", contrast_question=None)`
  con validación de rango por nivel: `core` exige `25 <= target_size <= 35` (sin cambio); `satellite`
  exige `8 <= target_size <= 10` y un `contrast_question` no vacío; cualquier otro valor de `tier`
  lanza `ValueError`.
- El comando `sample` de `phase0_cli.py` acepta `--tier {core,satellite}` (por defecto `core`) y
  `--contrast-question TEXT`, y escribe ambos campos en el sobre de `sample.json`.
- El comando `comments` de `phase0_cli.py` omite por defecto el muestreo de comentarios cuando
  `tier == "satellite"`, salvo que se invoque con `--force-comments` (que exige `--contrast-question`
  para dejar registrada la hipótesis que justifica el gasto de cuota), y registra
  `"status": "skipped_satellite_default"` en `run-state.json` cuando se omite.

Esta extensión se ejecuta como una tarea de motor propia (Task 8 del plan actualizado, ver §6) antes
de la Task 9 (inventario y muestra de los diez referentes). No se escribe código como parte de esta
spec: la spec sólo fija el contrato que la Task 8 debe implementar mediante rojo/verde.

## 6. Efecto sobre el plan de implementación

`docs/superpowers/plans/2026-08-31-fase-0-investigacion.md` queda actualizado en la misma fecha de
esta spec para reflejar el 5+5 tiered:

- Global Constraints: la restricción "3 canales en español y 3 en inglés" queda sustituida por la
  selección de diez referentes en dos niveles descrita en §3–4 de esta spec; se conserva una nota
  histórica explícita sobre la restricción original y la fecha del cambio.
- Mapa de archivos: la carpeta `docs/fase-0/referentes/` pasa de `{es-01,es-02,es-03,en-01,en-02,en-03}`
  a los diez `reference_id` reales de §3, distinguiendo núcleo de satélite.
- Task 7 se conserva como registro histórico de lo ya ejecutado (propuesta 3+3), con una nota que
  remite a esta spec para el alcance vigente.
- Se inserta una nueva Task 8 (motor, TDD, §5 de esta spec) antes de la task que ejecuta inventario y
  muestra masiva, que se renumera a Task 9. Las tasks de análisis, síntesis y cierre se renumeran a
  Task 10, 11 y 12 respectivamente, con su contenido ajustado a diez referentes y dos niveles.

## 7. Gates

1. **Gate de alcance (Camilo) — cumplido.** Aprobación literal registrada en §1 de esta spec.
2. **Gate técnico (Codex + auditoría Claude) — pendiente.** Antes de ejecutar la Task 9 (inventario y
   muestra masiva), la Task 8 de motor debe quedar implementada, con pruebas rojas/verdes y suite
   completa en verde. Claude audita la coherencia del contrato extendido; no decide estrategia.
3. **Gate de selección estratégica en `docs/fase-0/02-matriz-seleccion.md` — pendiente de Codex.** Esta
   spec aprueba el *alcance* 5+5 tiered y la membresía núcleo/satélite; no reescribe el objeto de
   auditoría `fase-0/seleccion-referentes`, que sigue en `EN_AUDITORIA` con su propuesta interna 3+3.
   Codex debe actualizar ese objeto para reflejar el 5+5 tiered y reabrir su ciclo de auditoría antes
   de cerrar Task 7 como superseded.
4. **Task 12 (cierre de Fase 0):** verifica exactamente 5 `es-*` y 5 `en-*` entre los diez
   seleccionados, seis marcados `tier=core` (incluida `es-eloisa-wolf`) y cuatro `tier=satellite`,
   rangos de muestra por nivel, `contrast_question` no vacía en cada satélite, fuente/captura de los
   diez inventarios y cero transcripciones versionadas. El cierre sigue requiriendo aprobación final
   de Camilo, independiente de esta aprobación de alcance.

## 8. Criterios de aceptación actualizados (sustituyen los de §15 "Investigación" de la spec de
   fundación, para esta Fase 0)

- Longlist de 10–15 candidatos con identidad verificada (sin cambio).
- Diez referentes seleccionados con matriz y aprobación de Camilo: cinco en español y cinco en
  inglés, seis marcados `tier=core` (incluida `es-eloisa-wolf`) y cuatro `tier=satellite`.
- Inventario contrastado contra el conteo público disponible de los diez canales.
- Muestra profunda regenerable de 25–35 piezas por canal núcleo, o excepción documentada cuando el
  catálogo sea menor.
- Dossier dirigido regenerable de 8–10 piezas por canal satélite, con `contrast_question` no vacía,
  o excepción documentada cuando el catálogo sea menor.
- Comentarios muestreados por defecto sólo en núcleos; en satélites, sólo con hipótesis explícita
  registrada.
- Toda conclusión importante enlazada a video, URL y timestamp o dato de inventario.
- Estadísticas con fecha de captura.
- Cero transcripciones completas de terceros en Git.
- Comparativas de seis columnas (núcleos) más anexo de cuatro satélites, y conclusión estratégica
  completa.
- Auditoría de Claude cerrada sin hallazgos críticos o altos pendientes.
- Aprobación final de Camilo antes de iniciar el diseño profesional del canal.

## 9. Fuentes

- `.superpowers/sdd/2026-08-31-fase-0-investigacion/scope-3x3-vs-5x5-report.md` (2026-09-01):
  análisis de alcance y modelo B recomendado.
- `docs/fase-0/00-metodologia.md`, `01-longlist-referentes.md`, `02-matriz-seleccion.md`,
  `03-ledger-evidencia-puntajes.md`, `evidencias/manifest.json` (Task 7, `EN_AUDITORIA` a la fecha de
  esta spec): identidades confirmadas y puntajes de los diez `reference_id` seleccionados.
- `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md`: spec de fundación y Fase 0 vigente,
  no modificada por esta spec salvo en las secciones señaladas en el encabezado.
- `docs/superpowers/plans/2026-08-31-fase-0-investigacion.md`: plan de implementación actualizado en
  la misma fecha que esta spec.
