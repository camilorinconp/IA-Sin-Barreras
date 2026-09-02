# Matriz de selección y alcance aprobado 5+5

**Fecha de captura de fuentes:** 2026-09-01
**Objeto:** `fase-0/seleccion-referentes`
**Estado de auditoría:** `APROBADO`
**Decisión de selección:** `APROBADO`
**Fecha de aprobación:** 2026-09-02
**Gate técnico pendiente:** extensión y auditoría del motor `tier=core|satellite` antes del procesamiento masivo.

## Matriz ponderada

Los criterios y la fórmula están definidos antes de la investigación en
[00-metodologia.md](00-metodologia.md). Orden de columnas:
`I impacto`, `R relevancia`, `A autoridad`, `O originalidad`, `F formatos`, `C comunidad`,
`M marca`, `E empresa`, `K consistencia`, `D educación`.

| reference_id | I | R | A | O | F | C | M | E | K | D | Sustitución reproducible | Total / 100 | capacidad_referente |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | ---: | --- |
| `es-eloisa-wolf` | 3 | 4 | 4 | 3 | 4 | 3 | 4 | 3 | 3 | 3 | 9+12+8+6+8+6+8+6+3+3 | **69** | Arquitectura YouTube–negocio y marca experta; fuente comercial a delimitar. |
| `es-dotcsv` | 4 | 5 | 5 | 4 | 3 | 3 | 4 | 2 | 4 | 5 | 12+15+10+8+6+6+8+4+4+5 | **78** | Explicación visual de IA y rigor divulgativo. |
| `es-midudev` | 4 | 4 | 5 | 3 | 4 | 4 | 5 | 4 | 4 | 5 | 12+12+10+6+8+8+10+8+4+5 | **83** | Aprendizaje práctico, comunidad y construcción pública. |
| `es-cdeciencia` | 4 | 3 | 4 | 4 | 3 | 3 | 4 | 2 | 4 | 5 | 12+9+8+8+6+6+8+4+4+5 | **70** | Narrativa científica y contexto para no especialistas. |
| `es-la-hiperactina` | 4 | 4 | 4 | 3 | 3 | 3 | 5 | 2 | 3 | 5 | 12+12+8+6+6+6+10+4+3+5 | **72** | Comunicación cuidadosa en salud y ciencia. |
| `es-quantumfracture` | 4 | 3 | 5 | 5 | 4 | 3 | 4 | 2 | 5 | 5 | 12+9+10+10+8+6+8+4+5+5 | **77** | Ensayo científico de alta producción y conversación pública. |
| `en-ai-explained` | 3 | 4 | 4 | 4 | 3 | 3 | 3 | 3 | 3 | 3 | 9+12+8+8+6+6+6+6+3+3 | **67** | Síntesis de actualidad y límites de modelos; relevancia fuerte, no excepcional, para el enfoque local. |
| `en-matt-wolfe` | 3 | 4 | 4 | 3 | 5 | 3 | 5 | 5 | 4 | 3 | 9+12+8+6+10+6+10+10+4+3 | **78** | Ecosistema canal–curaduría–newsletter–producto. |
| `en-statquest` | 4 | 4 | 5 | 5 | 3 | 3 | 5 | 2 | 5 | 5 | 12+12+10+10+6+6+10+4+5+5 | **80** | Pedagogía visual de fundamentos estadísticos/ML. |
| `en-kurzgesagt` | 5 | 4 | 5 | 5 | 5 | 4 | 3 | 4 | 5 | 5 | 15+12+10+10+10+8+6+8+5+5 | **89** | Investigación, guion, visualización y transparencia editorial. |
| `en-coldfusion` | 3 | 4 | 4 | 4 | 4 | 3 | 4 | 3 | 4 | 3 | 9+12+8+8+8+6+8+6+4+3 | **72** | Serie documental sobre tecnología y negocios. |
| `en-the-futur` | 3 | 4 | 5 | 4 | 5 | 4 | 5 | 5 | 4 | 3 | 9+12+10+8+10+8+10+10+4+3 | **84** | Educación, comunidad y empresa alrededor del conocimiento. |

### Evidencia de los puntajes 4–5 y recalibración

El [ledger por criterio](03-ledger-evidencia-puntajes.md) contiene una fila para **cada** 4 o 5 con URL
directa, tipo, observación y fecha. La revisión bajó a 3 las capacidades sin una fuente específica
suficiente; por eso los totales cambiaron, sin forzar una selección. También se aplicó la regla de
adaptar/delimitar/descartar de [la metodología](00-metodologia.md#regla-de-adaptación-y-descarte-de-tácticas-comerciales):
Eloísa Wolf y The Futur quedan en `D=3`, no por vender en sí, sino porque su enseñanza y conversión deben
estudiarse por separado. En la revisión 2, AI Explained bajó `R=5→4` y total `70→67`: la fuente externa
sustenta relevancia fuerte, pero no impacto local excepcional. La actualización queda trazada en
`docs/auditoria/pendientes.md`.

## Propuesta histórica 3+3

Esta propuesta se conserva como antecedente de la decisión. Usó el total como señal y la complementariedad
como criterio; fue sustituida el 2026-09-02 por el alcance 5+5 en dos niveles.

| reference_id | Idioma | Capacidad distintiva que se investigará | Conexión con IA Sin Barreras |
| --- | --- | --- | --- |
| `es-dotcsv` | Español | Cómo explicar IA compleja en español mediante narrativa visual y criterio divulgativo. | Eleva la alfabetización necesaria para que organizaciones y ciudadanía evalúen soluciones reales. |
| `es-midudev` | Español | Aprender haciendo, comunidad, recursos y proyectos públicos. | Informa cómo pasar de explicación a acción, demos y recursos reutilizables para organizaciones locales. |
| `es-quantumfracture` | Español | Ensayo científico, producción y conversación pública contra la desinformación. | Añade un patrón de explicar problemas públicos complejos con rigor y narrativa, sin convertir el canal en una vitrina de herramientas. |
| `en-kurzgesagt` | Inglés | Sistema de investigación, guion, visualización y transparencia de fuentes. | Modelo de calidad para explicar un problema público sin sacrificar rigor ni comprensión. |
| `en-the-futur` | Inglés | Ecosistema educativo y marca–empresa alrededor de conocimiento especializado. | Referencia para ordenar la transición ética entre voz de Camilo, laboratorio y ejecución IgoTech. |
| `en-statquest` | Inglés | Pedagogía visual y descomposición de conceptos técnicos. | Ayuda a diseñar explicaciones de IA que no excluyan a decisores no técnicos. |

## Lectura histórica de exclusiones bajo 3+3

Todo este apartado describe únicamente la propuesta histórica anterior a la aprobación 5+5.

- **Mejor runner-up ES: `es-eloisa-wolf` (69).** Sigue siendo un caso útil de arquitectura de canal y
  negocio, pero la evidencia externa disponible no justifica sus anteriores 82 puntos: su orientación de
  ventas se estudia como contraste delimitado, no como patrón principal. `es-quantumfracture` (77) ocupa
  el tercer cupo por su capacidad distinta de narrativa pública rigurosa.
- **Mejor runner-up EN: `en-matt-wolfe` (78).** Su arquitectura canal–producto es valiosa, pero su
  relación con curaduría de herramientas, afiliación y promoción lo vuelve un buen contrapunto crítico,
  no el referente central para el mensaje impact-first. Se estudiará como fuente contextual si Camilo lo
  pide, no mediante el inventario profundo por defecto.
- `en-ai-explained` queda fuera por estar más concentrado en noticia/modelos que en operación con
  organizaciones; `en-coldfusion` aporta documental, pero cubre menos pedagogía y transparencia que
  Kurzgesagt; CdeCiencia y La Hiperactina son referencias secundarias de divulgación, no de IA aplicada.

## Selección vigente aprobada: seis núcleos y cuatro satélites

| reference_id | Idioma | Nivel | Función en el estudio |
| --- | --- | --- | --- |
| `es-dotcsv` | Español | Núcleo | Explicación visual y rigurosa de IA. |
| `es-midudev` | Español | Núcleo | Aprendizaje práctico, comunidad y recursos accionables. |
| `es-eloisa-wolf` | Español | Núcleo especializado | Arquitectura canal–marca–negocio, delimitando venta y growth hacking. |
| `es-quantumfracture` | Español | Satélite | Contraste de rigor y narrativa en asuntos públicos complejos. |
| `es-la-hiperactina` | Español | Satélite | Contraste de prudencia comunicativa en salud y servicios sensibles. |
| `en-kurzgesagt` | Inglés | Núcleo | Investigación, guion, visualización y transparencia. |
| `en-the-futur` | Inglés | Núcleo especializado | Puente educación–marca–comunidad–empresa, delimitando comercialización. |
| `en-statquest` | Inglés | Núcleo | Pedagogía visual para decisores no técnicos. |
| `en-matt-wolfe` | Inglés | Satélite | Contraste ético de arquitectura canal–producto. |
| `en-coldfusion` | Inglés | Satélite | Contraste de estructura documental para casos largos. |

**Decisión literal de Camilo (2026-09-02):** «Apruebo el alcance Fase 0 de 5+5 con seis núcleos y
cuatro satélites, incluyendo a Eloísa Wolf como núcleo especializado.»

La matriz mantiene los puntajes originales. Eloísa Wolf entra como núcleo especializado por decisión
estratégica explícita, no por una recalibración artificial. El siguiente gate es técnico: implementar y
auditar el soporte de niveles antes de inventariar o muestrear los diez canales.

Los dos candidatos fuera del alcance son `es-cdeciencia` (70) y `en-ai-explained` (67). CdeCiencia queda
como alternativa porque su narrativa científica se solapa con capacidades ya cubiertas, mientras La
Hiperactina aporta el contraste específico de comunicación prudente en salud y servicios sensibles. AI
Explained queda fuera por concentrarse en actualidad de modelos, una capacidad menos diferencial para el
objetivo de soluciones reales en organizaciones locales.
