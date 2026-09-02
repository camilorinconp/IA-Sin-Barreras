# Conciliación de inventarios — Fase 0

- Fecha de captura: 2026-09-02
- Motor: `youtube-analyzer@7a18849`
- Estado: `CONTRASTADO_SIN_CORRECCION_MANUAL`

Este control compara `statistics.videoCount` del canal con los IDs únicos recuperados desde su playlist
de subidas. El inventario conserva la respuesta observada; ninguna diferencia se corrige a mano.

| Referente | Declarados | Inventariados únicos | Delta inventario − declarado | Conciliación |
| --- | ---: | ---: | ---: | --- |
| Dot CSV | 230 | 231 | +1 | Un directo programado no emitido aparece en uploads y no en el contador público. |
| midudev | 1231 | 1231 | 0 | Coincidencia exacta. |
| Eloísa Wolf | 72 | 74 | +2 | Un directo programado explica una unidad; queda una unidad de divergencia entre superficies de la API. |
| QuantumFracture | 620 | 601 | −19 | La playlist pública devolvió menos IDs que el contador del canal; no hubo duplicados ni registros marcados como no disponibles. |
| La Hiperactina | 313 | 313 | 0 | Coincidencia exacta. |
| Kurzgesagt | 383 | 384 | +1 | Divergencia de una unidad entre playlist y contador; no hay duplicados ni emisiones programadas en el snapshot. |
| The Futur | 2270 | 2161 | −109 | La playlist pública devolvió menos IDs que el contador del canal; no hubo duplicados ni registros marcados como no disponibles. |
| StatQuest | 298 | 298 | 0 | Coincidencia exacta. |
| Matt Wolfe | 779 | 780 | +1 | Un directo programado no emitido aparece en uploads y no en el contador público. |
| ColdFusion | 583 | 582 | −1 | Divergencia de una unidad entre playlist y contador; no hubo duplicados ni registros marcados como no disponibles. |

## Lectura metodológica

- Coincidencia exacta: `midudev`, `La Hiperactina` y `StatQuest`.
- Delta explicado directamente por una emisión programada: `Dot CSV` y `Matt Wolfe`.
- Delta parcial: `Eloísa Wolf` contiene una emisión programada y una unidad residual.
- Delta entre superficies públicas: `QuantumFracture`, `Kurzgesagt`, `The Futur` y `ColdFusion`.
  Puede responder a diferencias de indexación, visibilidad o consistencia temporal entre
  `channels.statistics.videoCount` y la playlist de subidas; con una API key pública no se atribuye una
  causa más específica sin evidencia.
- Las muestras excluyen emisiones `upcoming`/`live` y duraciones ausentes o no positivas, pero los
  inventarios las preservan para mantener trazabilidad.

## Criterio de avance

Los diez catálogos son reproducibles, contienen IDs únicos y sus diferencias están declaradas. Los
deltas no bloquean la clasificación editorial ni la generación de muestras; sí deben conservarse como
limitación al interpretar cobertura total del canal.
