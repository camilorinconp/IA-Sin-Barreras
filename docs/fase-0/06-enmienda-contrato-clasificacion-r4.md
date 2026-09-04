# Enmienda R4 — contrato de clasificación editorial

**Estado:** `APROBADA_POR_CAMILO`
**Fecha:** 2026-09-03
**Origen:** LLM Council de Claude y aprobación posterior de Camilo.

## Cambio de principio

La evidencia proveniente de `description` no asigna ninguna etiqueta automática. Puede conservarse como
contexto de una cola humana, pero no determina formato. La razón empírica es `AUD-031` y `AUD-032`:
descripciones con recursos, enlaces y menciones externas causaron falsos positivos sobre el umbral.

## Fuentes permitidas para etiqueta automática

| Fuente | Uso permitido |
| --- | --- |
| `title` | Señal literal de formato o colección del vídeo propio. |
| `live_broadcast_content` | Sólo `live` o `upcoming` para `directo`; no asume directo archivado. |
| URL | Sólo señal literal inequívoca, como `/shorts/`; si no existe, no se infiere. |
| `description` | Nunca etiqueta; sólo evidencia auxiliar de una entrada humana en cola. |
| Duración | Nunca etiqueta; puede enviar un caso ambiguo a cola. |

## Taxonomía R4

| Etiqueta | Estado | Regla |
| --- | --- | --- |
| `directo` | automática | Título con DIRECTO, EN VIVO, LIVESTREAM o 🔴, sin señal de resumen/replay; o estado `live/upcoming`. |
| `entrevista` | automática | Título con «Entrevista a/con» o «Interview». |
| `serie` | automática | Título con `#N`, `Parte N`, `Temporada` o `Ep/Episodio N`, agrupado con al menos dos piezas del mismo prefijo. |
| `podcast` | limitada | Sólo si título o URL lo declara literalmente; ausencia es resultado válido. |
| `short` | limitada | Sólo si título o URL lo declara literalmente; duración sola sigue prohibida. |
| `conversion` | retirada | No alimenta clasificación ni estrato editorial automático. |
| `largo` | descriptiva | No alimenta el selector. |

## Cola humana y selección

- Sólo ingresan piezas que podrían competir por los seis cupos editoriales; máximo 30 por canal.
- Sin señal se marca `sin_señal` y queda fuera de cola, no se fuerza una categoría negativa.
- La evidencia humana conserva cita literal, campo, URL y decisión.
- Si el estrato cambia menos de 30 % frente a la muestra histórica, se registra «sin diferencia material»
  y deja de ser bloqueante.

## Gate de última ronda

1. Auditoría Claude: 100 % de etiquetas duras si son ≤60; pasa con ≤10 % y máximo tres falsos positivos.
2. Cobertura: toda señal de título queda etiquetada, excluida por regla documentada o en cola.
3. Regresiones negativas: IDs de `AUD-031/H28` y `AUD-032/H34-H35` no reciben etiqueta automática.
4. Regresiones positivas: `DATA COFFEE #N`, `IA NOTEBOOK #N` y `Parte N` reciben `serie` por título.
5. Si falla, estado `ESTRATO_RETIRADO`; no hay quinta ronda regex.
