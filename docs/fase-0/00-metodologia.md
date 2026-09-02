# Metodología de selección de referentes

**Fecha de investigación:** 2026-09-01
**Objeto:** `fase-0/seleccion-referentes`
**Estado de auditoría:** `APROBADO`
**Gate de decisión estratégica:** `APROBADO`
**Fecha de aprobación:** 2026-09-02

## Propósito y límite de esta entrega

Esta etapa selecciona canales para investigar en profundidad; no afirma todavía patrones de sus vídeos ni
ejecuta inventarios, transcripciones o análisis de comentarios. El resultado usa páginas públicas actuales
para confirmar identidad y una evaluación comparativa inicial. Camilo aprobó el 2026-09-02 diez referentes
en dos niveles; la adquisición masiva sólo comienza después de extender y auditar el motor para respetar
esa profundidad diferenciada.

La selección sirve a la arquitectura `Camilo Rincón → IA Sin Barreras → IgoTech`: autoridad personal con
criterio, un laboratorio público de soluciones verificables y, sólo después, ejecución empresarial. Por
ello se penaliza que un canal sea principalmente una vitrina de herramientas, afiliación o promesas de
dinero, aunque tenga gran alcance.

## Universo, fecha y regla de identidad

Se construyó una longlist equilibrada de seis canales principalmente en español y seis principalmente en
inglés. Cada identidad queda anclada a un `channel_id` de YouTube, no a un nombre, una captura de
suscriptores o un handle mutable. Para cada fila se conservaron dos URLs públicas: la canónica por ID y
una segunda URL directa del canal o del sitio/perfil oficial. Las URL fueron consultadas el 2026-09-01 y
se enumeran en [el manifiesto de evidencias](evidencias/manifest.json).

Una identidad que no pudiera demostrar correspondencia inequívoca entre nombre, handle y `channel_id`
habría quedado como `IDENTIDAD_NO_CONFIRMADA` y fuera de la matriz. En esta longlist no queda ninguna
fila en ese estado. Las métricas vivas no son insumo de la selección: se capturarán con fecha al inventariar
los diez canales aprobados.

## Escala de puntuación

| Puntaje | Interpretación |
| ---: | --- |
| 0 | Sin evidencia pública suficiente. |
| 1 | Evidencia débil, aislada o contradictoria. |
| 2 | Evidencia limitada; capacidad incipiente o poco transferible. |
| 3 | Capacidad competente y verificable, con límites claros. |
| 4 | Capacidad fuerte, repetida y claramente transferible. |
| 5 | Capacidad excepcional: referencia de estudio prioritario y evidencia pública específica. |

Las celdas de 4 o 5 en la matriz tienen una fila de evidencia por criterio, con URL directa, tipo de
evidencia, observación y fecha, en el [ledger de puntajes](03-ledger-evidencia-puntajes.md). Un puntaje
no es una medición de fama ni una recomendación comercial.

## Criterios y fórmula reproducible

| Código | Criterio | Peso |
| --- | --- | ---: |
| I | Impacto verificable fuera de YouTube | 15 % |
| R | Relevancia para barreras locales, ciudadanía u organizaciones | 15 % |
| A | Autoridad construida | 10 % |
| O | Calidad y originalidad | 10 % |
| F | Uso profesional de formatos YouTube | 10 % |
| C | Construcción de comunidad | 10 % |
| M | Integración con marca personal | 10 % |
| E | Conexión contenido–proyectos/empresa | 10 % |
| K | Consistencia histórica | 5 % |
| D | Educación antes que promoción/tendencia | 5 % |

El total se calcula sobre 100, sin redondeo intermedio:

```text
total = 3I + 3R + 2A + 2O + 2F + 2C + 2M + 2E + K + D
```

Esto equivale a `Σ(puntaje_0_a_5 / 5 × peso_porcentual)`. La suma de los coeficientes es 20;
por tanto el máximo posible es 100. Las sumas por fila y sus sustituciones aparecen en la matriz.

## Regla de adaptación y descarte de tácticas comerciales

El criterio `D` no premia que un creador venda formación, patrocinio, afiliación o consultoría. Puntúa la
evidencia de que la enseñanza conserva un valor autónomo antes de la conversión. Al estudiar los canales,
IA Sin Barreras clasifica cada táctica comercial así:

| Tratamiento | Se puede estudiar | Se descarta |
| --- | --- | --- |
| **Adaptar** | Transparencia de fuentes/afiliados, relación de largo plazo con la audiencia, recursos abiertos y una escalera ética de servicios posterior al valor público. | — |
| **Delimitar** | Arquitectura de newsletter, comunidad o producto sólo como caso de sostenibilidad y con la atribución comercial explícita. | No se convierte una táctica en recomendación sin evidencia de beneficio para el público local. |
| **Descartar** | — | Ganchos de escasez, promesas de ingreso, ranking de herramientas por comisión, presión de compra, growth hacks y cualquier conversión que sustituya la medición de impacto en organizaciones o ciudadanía. |

Por esta regla, Eloísa Wolf y The Futur quedan con `D=3`: hay evidencia de enseñanza/arquitectura útil,
pero también una orientación comercial que se debe **delimitar**, no replicar. Las decisiones de
monetización de IA Sin Barreras se evaluarán por impacto documentado y adecuación local, no por ingresos
o visualizaciones.

## Cómo se toma la decisión

1. Se puntúan las doce identidades confirmadas con las mismas reglas.
2. La propuesta histórica 3+3 se utilizó como punto de partida, no como decisión automática.
3. Camilo aprobó exactamente cinco referentes por idioma, distribuidos en seis núcleos y cuatro satélites,
   buscando capacidades complementarias. Eloísa Wolf es núcleo especializado por decisión expresa, no por
   puntaje dominante.
4. Los núcleos reciben investigación plena; los satélites responden preguntas de contraste fijas. Esta
   diferencia evita multiplicar costo sin perder diversidad estratégica.
5. Se documenta el mejor candidato excluido de cada idioma y por qué su capacidad queda cubierta o fuera
   del propósito local.
6. Claude revisa identidad, fuentes, aritmética, consistencia documental y sesgos. Su auditoría puede llevar
   el objeto a `APROBADO`, pero no sustituye la decisión estratégica de Camilo.

## Qué se investigará después de la aprobación

Para cada `reference_id` aprobado, el motor hermano `youtube-analyzer` registrará el catálogo público con
`captured_at`. Cada núcleo tendrá una muestra reproducible de 25–35 piezas y comentarios por defecto; cada
satélite tendrá un dossier dirigido de 8–10 piezas, una pregunta de contraste explícita y ningún análisis
de comentarios por defecto. Sólo se conservarán resultados derivados versionables: no se versionarán vídeo,
audio ni transcripciones completas de terceros. Esta aprobación no autoriza aún el procesamiento masivo:
antes debe completarse y auditarse la extensión técnica `tier=core|satellite`.
