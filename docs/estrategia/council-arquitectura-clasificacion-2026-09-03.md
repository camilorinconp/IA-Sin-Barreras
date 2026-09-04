# Veredicto LLM Council — arquitectura de clasificación editorial

**Fecha:** 2026-09-03
**Estado:** `PENDIENTE_ENMIENDA_DE_CAMILO`
**Método:** cinco asesores internos de Claude, cinco revisiones anónimas y chairman; local, sin red, sin escritura ni secretos.

## Decisión recomendada

Adoptar la opción **B reformulada**: reducción de fuente con verificación humana sólo para candidatos
que compiten por el estrato editorial. No ejecutar una quinta ronda del clasificador actual.

| Componente | Regla recomendada |
| --- | --- |
| Fuente automática | Sólo `title`, `url` y `live_broadcast_content`; `description` nunca asigna etiqueta. |
| Etiquetas automáticas | `directo`, `entrevista`, `serie`; `podcast` y `short` sólo con señal literal en título/URL. |
| Conversión | Se retira del automatismo y no alimenta el estrato editorial. |
| Duración | Nunca etiqueta; únicamente puede enviar a cola un caso ambiguo. |
| Cola humana | Máximo 30 piezas por canal, sólo si compiten por los seis cupos editoriales. |
| Playlists | Fuente futura opcional; no disponible en el inventario actual, por tanto no es base de esta ronda. |

## Razones

- `AUD-031` y `AUD-032` mostraron que los falsos positivos nacen de descripciones con enlaces y referencias a terceros.
- `conversion` no es formato y su señal actual no alcanza precisión defendible.
- Revisar 231 vídeos por canal es coste improductivo: el objetivo real es cubrir hasta seis cupos de una muestra de 30.
- La regla contractual del 30 % permite documentar que el estrato no aporta diferencia material, sin forzar clasificación.

## Gate para la última ronda

1. Cero etiquetas cuya única evidencia sea `description`.
2. Cero etiquetas automáticas `conversion`.
3. Etiquetas con cita literal y URL; la cita debe pertenecer al campo declarado.
4. Regresiones negativas obligatorias para los IDs de `AUD-031/H28` y `AUD-032/H34-H35`.
5. Regresiones positivas para colecciones tituladas `DATA COFFEE #N`, `IA NOTEBOOK #N` y `Parte N`.
6. Claude audita el 100 % de etiquetas duras si son hasta 60; aprobación requiere ≤10 % y máximo tres falsos positivos.
7. Informe de cobertura: cada señal de título se etiqueta, excluye por regla documentada o pasa a cola.
8. Cola humana ≤30 por canal.
9. Tras el gate, si la muestra cambia <30 %, registrar «sin diferencia material» y volver el estrato metadato no bloqueante.
10. Si falla, estado `ESTRATO_RETIRADO`; no habrá quinta ronda.

## Primera acción aprobable

Sin modificar el motor: re-puntuar las etiquetas existentes con regla título-solo y producir una tabla
«sobrevive / cae / cita». Con esa evidencia, Camilo aprueba o ajusta una enmienda de una página al contrato.
Sólo después puede implementarse la última ronda.
