# Outbox de auditoría Claude

## Propósito y propiedad

Este es el único archivo de auditoría que Claude puede modificar. Claude registra aquí hallazgos independientes; no reescribe el objeto auditado, `pendientes.md` ni `_objetos-cerrados.md`.

## Cómo registrar un hallazgo

1. Lee el objeto y sus fuentes, y reproduce la afirmación antes de reportarla.
2. Toma el siguiente ID `AUD-NNN` monotónico y único.
3. Añade el encabezado, la afirmación, pasos reproducibles y evidencia o fuente.
4. Cita siempre la ubicación como `ruta/archivo.md:línea`.

Plantilla del encabezado (sustituye sus valores y retira los delimitadores de código al crear un hallazgo real):
`## [YYYY-MM-DD HH:MM] AUD-001 alto — ruta/archivo.md:línea`

Severidades válidas: `crítico`, `alto`, `medio`, `bajo`.

## Hallazgos

SIN_HALLAZGOS.
