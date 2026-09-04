# Contrato de clasificación editorial — Fase 0

**Estado:** `APROBADO_POR_CAMILO`  
**Fecha:** 2026-09-02  
**Origen:** veredicto del LLM Council de Claude (cinco asesores, revisión cruzada y chairman) y aprobación posterior de Camilo.

**Enmienda vigente:** [R4 — reducción de fuentes y taxonomía](06-enmienda-contrato-clasificacion-r4.md),
aprobada por Camilo el 2026-09-03. Cuando exista conflicto, R4 prevalece sobre las reglas originales.

## Propósito

Clasificar el catálogo público completo de cada uno de los diez referentes con reglas conservadoras,
reproducibles y trazables antes de regenerar la muestra profunda. La clasificación no usa LLM, no infiere
formatos por duración ni convierte una ausencia de evidencia en una etiqueta.

Las muestras actuales de 216 piezas son candidatas históricas: sirven para comparar el efecto del nuevo
muestreo, no para delimitar el universo de clasificación.

## Sobre del archivo

Cada `docs/fase-0/referentes/<reference-id>/clasificacion-editorial.json` usa este sobre:

```json
{
  "schema_version": "1.0",
  "reference_id": "es-dotcsv",
  "source_inventory": {
    "path": "inventario.json",
    "captured_at": "2026-09-02T20:28:51Z",
    "inventory_sha256": "<sha256>"
  },
  "classifier": {
    "method": "deterministic_human_editorial",
    "classified_at": "<UTC ISO-8601>",
    "engine_commit": "7a18849"
  },
  "allowed_labels": ["largo", "short", "directo", "entrevista", "podcast", "serie", "conversion"],
  "videos": [
    {
      "video_id": "<id>",
      "labels": ["serie"],
      "evidence": [
        {
          "label": "serie",
          "type": "title|description|playlist|channel_signal|url",
          "source": "https://www.youtube.com/watch?v=<id>",
          "quote": "señal literal breve",
          "observed_at": "<UTC ISO-8601>"
        }
      ],
      "ambiguity": {
        "status": "none|ambiguous|missing",
        "reason": "<vacío si status=none>",
        "resolution": "exclude|human_review|unclassified"
      }
    }
  ]
}
```

Toda etiqueta tiene al menos una evidencia literal. Un vídeo con `labels: []` debe marcar
`ambiguity.status` como `ambiguous` o `missing`; no se presupone una etiqueta negativa.

## Taxonomía y jerarquía de evidencia

| Etiqueta | Se asigna sólo con evidencia visible | No es evidencia suficiente |
|---|---|---|
| `short` | URL, metadata, playlist, título o descripción que diga inequívocamente Shorts/Short. | Duración corta por sí sola. |
| `directo` | Estado de emisión, título, descripción o playlist que indique live, emisión, Q&A en vivo o livestream. | Conversación grabada sin señal de emisión. |
| `entrevista` | Invitado o entrevista explícitos en título, descripción o playlist. | Mencionar a otra persona. |
| `podcast` | Podcast o episodio identificado explícitamente por el canal. | Vídeo largo de conversación. |
| `serie` | Serie, temporada, colección o secuencia nombrada explícitamente. | Numeración aislada sin contexto. |
| `conversion` | CTA verificable a compra, inscripción, aplicación, membresía, curso, comunidad, recurso descargable o patrocinio. | Enlace social genérico, mención de herramienta/producto o “sígueme” sin acción verificable. |
| `largo` | Señal explícita de pieza editorial larga o de formato largo. | Duración por sí sola. |

`conversion` es una etiqueta transversal de intención, no un formato. `largo` se conserva como metadato
descriptivo, pero no participa en las seis etiquetas que el selector puede usar para diversificar el
estrato editorial (`serie`, `directo`, `entrevista`, `podcast`, `short`, `conversion`).

## Muestreo y control humano

El clasificador se aplica al inventario completo. Al regenerar `sample.json`, el selector no puede
priorizar piezas sólo por el número de etiquetas: debe favorecer diversidad de las seis etiquetas
editoriales y conservar los estratos de desempeño aprobados. Se persisten `as_of`, hash del inventario y
commit del motor en los artefactos de salida.

El piloto de Dot CSV debe cubrir los IDs elegibles, excluir el directo programado `S34mHkQ8yoI`, validar
vocabulario, trazabilidad y unicidad, y registrar toda ambigüedad. Antes de escalar a los nueve canales,
Claude hará una auditoría ciega de una submuestra contra las evidencias citadas; una etiqueta sin evidencia
literal es hallazgo y un desacuerdo en etiquetas duras superior al 10 % bloquea el escalamiento.

La comparación entre la muestra final y las 216 candidatas se documenta. Si cambia menos del 30 %, se
registra que el estrato editorial no aportó una diferencia material, sin forzar cambios artificiales.
