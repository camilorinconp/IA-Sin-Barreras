---
estado: APROBADO
aprobado_por: Camilo Rincón
fecha: 2026-09-03
alcanza: Task 10–11 de Fase 0
---

# Enmienda — muestreo curado para construir el canal

## Decisión

Se conserva el inventario completo y la muestra reproducible de los diez referentes, pero Fase 0 no
requiere analizar exhaustivamente 182–250 transcripciones. El objetivo vigente es diseñar un canal
profesional, no construir un producto de inteligencia competitiva.

La evidencia profunda se reduce a una selección curada y verificable:

| Nivel | Cobertura curada | Propósito |
| --- | ---: | --- |
| Seis núcleos | 10 piezas por canal | Identificar propuesta, formato, narrativa, producción, CTA observable y límites. |
| Cuatro satélites | 3 piezas por canal | Responder la pregunta de contraste, sin representar exhaustivamente el canal. |
| Núcleos | Comentarios ya capturados | Identificar señales agregadas, sin inferir demografía o conversión. |

La selección conserva diversidad de alcance, recencia y formato desde `sample.json`. Cada análisis debe
indicar fuente disponible, fecha, URL y limitación. Si no existe fuente suficiente, se marca
`SIN_EVIDENCIA_DE_CONTENIDO`; no se rellena con inferencia.

## Consecuencias

- El clasificador editorial permanece `ESTRATO_RETIRADO` y no se reabre.
- `IpBlocked` deja de bloquear Fase 0: una pieza con fallo puede sustituirse por otra pieza elegible con
  evidencia pública accesible, registrando el motivo.
- El análisis automático existente de Dot CSV se usa sólo cuando su evidencia sea revisable; errores de
  ASR o timestamps no verificables no sustentan decisiones.
- Task 11 sigue requiriendo comparativas y decisiones `ADOPTAR`, `ADAPTAR`, `DELIMITAR` o `DESCARTAR`;
  ninguna decisión habilita publicación sin aprobación explícita de Camilo.

## Gate de cierre actualizado

Fase 0 queda lista para decisión cuando existan 60 análisis núcleo, 12 fichas de contraste satélite,
seis síntesis de audiencia/patrones, comparativas, conclusiones y auditoría integral. La falta de una
fuente se declara como limitación y sólo bloquea si invalida una conclusión estratégica.
