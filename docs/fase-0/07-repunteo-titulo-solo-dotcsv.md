# Repunteo título-solo — Dot CSV

**Fecha:** 2026-09-03
**Propósito:** evidencia previa a la última ronda R4; no modifica el motor ni reemplaza auditoría.

## Resultado

Sobre las 42 etiquetas del artefacto `c8ce8a8`, la regla R4 título‑solo conserva **29** y descarta
**13**. Los descartes corresponden a formatos o conversiones inferidos desde descripción; confirma el
diagnóstico de las auditorías sin revisar los 231 vídeos manualmente.

## Etiquetas que caen

| ID | Etiqueta previa | Título | Razón R4 |
| --- | --- | --- | --- |
| `CIz1uaAamLs` | entrevista | El Robot Sophia ¿Progreso o fraude? | La entrevista estaba en una fuente descrita, no en título. |
| `7cYDpfVJ8Us` | directo | Q&A sobre Inteligencia Artificial y Youtube | Q&A aislado no es emisión. |
| `LTJbqERH3So` | directo | Noticias de Mayo y Q&A sobre Inteligencia Artificial | Sin señal de directo en título. |
| `yd4UfYcMx1k` | conversion | El 2018 ha sido ABURRIDO... | Conversión retirada del automatismo. |
| `JVT7ITIZY7I` | podcast | GPT-2… Data Coffee #9 | Podcast provenía de enlace externo. |
| `5SkQuT3kZOc` | conversion | ¡Esta IA juega al ESCONDITE demasiado bien! | «aplicarlos» no es CTA. |
| `iFLTkgA5q6A` | directo | GPT-3: ¿una IA que puede programar? | Es resumen de un directo previo. |
| `dnLWyi1KwQc` | directo | ¿Qué es el EDGE AI? | Mención de directo futuro en descripción. |
| `0BW9W9cuwR0` | directo | CLIP: El ojo más potente… | Enlace a directo de tercero. |
| `nqXn1JSEHGo` | conversion | DALL·E 2… | Conversión retirada del automatismo. |
| `Lln4e5fcTcw` | entrevista | Me he clonado con IA… | No cumple «Entrevista a/con» en título. |
| `Sfnu5OmAITA` | podcast | Lo que OpenAI no quería… | Podcast provenía de enlace externo. |
| `ekK_nwwMd4U` | entrevista | Más calidad que Midjourney… | Entrevista sólo en descripción. |

## Etiquetas que sobreviven

- **Directo:** 26 títulos con DIRECTO, en vivo, livestream o 🔴; incluye `sBGw7h5WsKw`,
  `z9a-GywUXzA`, `RJgybFhHIEw`, `Yd9R2LwLDN4`, `PlhH-NcJg2U`, `ZyzfhvxidjI`, `AOy0VHe4a0w`,
  `5z223SxlAcA`, `hZNrlHmA4WQ`, `AQFPTQxO1Ls`, `XfQFi21S03U`, `aNep_aklBEI`, `QAUIMIQ1HBw`,
  `KoswX3uaLYk`, `M56AQ3mKHDM`, `QN7daU02VFc`, `ySbVqsAyfrc`, `l4Ypi8wqUjk`, `i4t7L2oKWkQ`,
  `LrcN9Fs7s9U`, `fqkXPgqzps0`, `Zg-5SAESkDA`, `VpmvofqVpiI`, `JxIVgWQSv_c`, `LL_yju7CxdI`
  y `S34mHkQ8yoI` por estado upcoming, que el selector sigue excluyendo.
- **Entrevista:** `7s3u4ehu9gI`, `UsG52AywMLI` y `LbWjVNjlpjA` contienen señal literal en título.

## Implicación

R4 no pretende recuperar todo formato existente. Prioriza precisión y documenta la cobertura limitada;
la cola humana sólo se aplicará a candidatos que puedan afectar la muestra.
