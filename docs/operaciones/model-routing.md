# Enrutamiento de modelos en Codex

## Objetivo

Usar el modelo de menor costo que pueda completar cada unidad de trabajo con seguridad. El sistema no distribuye consumo por partes iguales: Terra coordina, Luna explora, Spark implementa cambios acotados y Sol revisa decisiones de alto riesgo.

> **Modo ahorro — vigente hasta el 2026-09-09 inclusive.** Luna es el agente preferente para documentación, inventario, análisis y comparación de evidencia. Spark se limita a implementaciones pequeñas, deterministas y previamente delimitadas. No se ejecutan subagentes en paralelo. Antes de usar Terra o Sol se requiere autorización explícita de Camilo. Terra se conserva como arquitectura permanente y recupera su función coordinadora al expirar este ciclo.

## Topología

```text
Terra Medium, velocidad estándar — coordinador y propietario del resultado
├── explorer-luna — lectura, inventario y síntesis repetitiva
├── builder-spark — implementación pequeña y determinista
└── reviewer-sol — revisión crítica sin escrituras
```

El coordinador puede abrir hasta tres hilos de subagente. La concurrencia se usa solo para dos o más tareas independientes. Nunca se asigna el mismo archivo a dos agentes y solo un agente escritor trabaja sobre cada conjunto de rutas.

## Matriz de decisión

| Necesidad | Agente | Modelo y esfuerzo | Restricción |
|---|---|---|---|
| Buscar archivos, inventariar fuentes, resumir documentos o comparar evidencia | `explorer-luna` | GPT-5.6 Luna, low | Solo lectura |
| Crear o ajustar un script pequeño con alcance y criterio de éxito definidos | `builder-spark` | GPT-5.3 Codex Spark, medium | Un conjunto exclusivo de archivos; sin decisiones de arquitectura |
| Coordinar una tarea diaria, depurar una integración o integrar resultados | Agente principal | GPT-5.6 Terra, medium | Responsable de alcance, verificación y síntesis |
| Revisar RLS, seguridad, migraciones, producción, arquitectura o cambios irreversibles | `reviewer-sol` | GPT-5.6 Sol, high | Solo lectura; informa hallazgos, no implementa |

## Reglas de enrutamiento

1. El agente principal conserva el contexto y decide si delegar.
2. No se crean subagentes para una tarea simple que Terra pueda resolver directamente.
3. Durante el modo ahorro no se ejecutan subagentes en paralelo; las tareas delegadas se realizan secuencialmente. Fuera de ese modo, Luna y Spark pueden operar en paralelo únicamente si sus archivos y resultados son independientes.
4. Toda escritura tiene un único propietario. Los agentes de lectura no modifican archivos.
5. Durante el modo ahorro, Sol y Terra requieren autorización explícita de Camilo antes de cualquier uso. Fuera de ese modo, Sol se usa desde el inicio para seguridad, RLS, migraciones o producción; en los demás casos entra solo en la revisión final cuando el riesgo lo justifique.
6. Si Spark falla dos veces, encuentra ambigüedad o necesita ampliar el alcance, devuelve el control a Terra.
7. La salida de cada subagente debe incluir evidencia, rutas afectadas, verificación ejecutada y asuntos no resueltos.
8. La paralelización se evita cuando el costo de compartir contexto supera el beneficio; los subagentes consumen su propio presupuesto de modelo y herramientas.

## Activación desde un prompt

Para una tarea paralelizable:

```text
Lee docs/operaciones/model-routing.md. Delega únicamente las partes independientes a los agentes registrados, respeta la regla de un solo escritor por ruta y reúne la evidencia antes de continuar.
```

Para inspeccionar los hilos durante la ejecución en Codex CLI 0.152.1, usar `/agents`. La documentación publicada todavía muestra `/agent`, pero la CLI instalada reconoce la forma plural.

## Fallback

- Si no aparece un agente personalizado, reiniciar Codex desde la raíz del proyecto y comprobar `/agents`.
- Si Spark no está disponible, el coordinador reasigna la implementación acotada a Terra; no la eleva automáticamente a Sol.
- Si una tarea requiere imágenes o una ventana de contexto mayor que la disponible en Spark, usar Terra.
- Si un subagente falla al iniciar, continuar secuencialmente y registrar el fallo; no aumentar concurrencia para compensarlo.

## Alcance

Esta política configura Codex local. No crea un router de API, no reparte límites de manera garantizada y no autoriza publicación, merge, push ni cambios sobre datos sensibles.
