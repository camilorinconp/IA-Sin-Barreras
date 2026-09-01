# Web local y despliegue heredado

## Propósito

Este runbook conserva la operación de la aplicación Vite/React existente. No
autoriza cambios de componentes, estilos ni rediseño antes de cerrar la Fase 0.

## Requisitos

- Node.js y npm instalados. La instrucción heredada recomienda instalar Node con
  [nvm](https://github.com/nvm-sh/nvm#installing-and-updating).
- Trabajar en la raíz del repositorio que se va a operar.

## Desarrollo y verificación local

Para un checkout ya existente, instalar exactamente el lockfile y levantar el
servidor de desarrollo:

```sh
npm ci
npm run dev
```

Antes de entregar cambios, generar la compilación de producción:

```sh
npm run build
```

El paquete también declara `npm run deploy`, que publica el directorio `dist`
con `gh-pages`. No se ha verificado en esta sesión un destino de GitHub Pages ni
se debe ejecutar ese comando sin confirmar el destino de publicación.

## Instrucciones heredadas de edición

El proyecto conserva una integración heredada con
[Lovable](https://lovable.dev/projects/43e40efe-6143-4957-a574-b288b775dbf2).
Los cambios hechos desde Lovable se describían como commits automáticos a este
repositorio; los cambios locales empujados al repositorio se describían como
visibles en Lovable. Esta es una instrucción preservada, no una comprobación de
conectividad hecha en esta sesión.

Para clonar un checkout nuevo, la guía heredada indicaba:

```sh
git clone <YOUR_GIT_URL>
cd <YOUR_PROJECT_NAME>
npm i
npm run dev
```

En un checkout con `package-lock.json`, preferir `npm ci` para instalaciones
reproducibles. Como alternativas de edición, la guía heredada indica editar y
confirmar archivos directamente en GitHub, o crear un Codespace desde
`Code → Codespaces → New codespace` y después hacer commit y push.

## Despliegue y dominio heredados

- La guía heredada de Lovable indica `Share → Publish` para publicar.
- Para un dominio personalizado, indica `Project → Settings → Domains → Connect
  Domain` en Lovable.
- El script de repositorio disponible hoy es `npm run deploy` (`gh-pages -d
  dist`).

No hay evidencia en este runbook de que Lovable, GitHub Pages o un dominio estén
activos. Confirmar el proveedor y el destino antes de publicar.

## Stack conservado

Vite, TypeScript, React, shadcn-ui y Tailwind CSS.
