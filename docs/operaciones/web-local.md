# Web local y despliegue heredado

## Propósito

Este runbook conserva la operación de la aplicación Vite/React existente. No
autoriza cambios de componentes, estilos ni rediseño antes de cerrar la Fase 0.

## Requisitos

- Node.js y npm instalados mediante un gestor de versión por proyecto. La instrucción heredada recomienda
  [nvm](https://github.com/nvm-sh/nvm#installing-and-updating); no instalar dependencias de la aplicación
  globalmente.
- Trabajar en la raíz del repositorio que se va a operar.
- `npm ci` crea `node_modules` local al checkout y aislado del Node global. Si el proyecto incorpora
  scripts Python durante Fase 0, crear primero `.venv` en la raíz y usar exclusivamente sus binarios.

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
con `gh-pages`. Es una ruta manual heredada y no debe ejecutarse sin confirmar
el destino de publicación.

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

## Despliegue versionado y rutas heredadas

El repositorio contiene `.github/workflows/deploy.yml`. Ese workflow se dispara
automáticamente con cada `push` a `main` y también permite ejecución manual;
compila la aplicación y entrega `dist/` a GitHub Pages mediante
`actions/deploy-pages`. Por tanto, un push a `main` es una operación con posible
efecto de publicación, no sólo sincronización Git. Antes de hacerlo hay que
confirmar en GitHub el estado de Pages, la URL esperada y que la rama integrada
es la correcta. Este runbook no ejecutó ni verificó un despliegue remoto.

El workflow usa hoy `npm install`, mientras la verificación local usa `npm ci`.
Esa diferencia queda declarada como deuda heredada; no se cambió el workflow en
la fundación para evitar alterar la ruta de publicación sin un gate externo.

- La guía heredada de Lovable indica `Share → Publish` para publicar.
- Para un dominio personalizado, indica `Project → Settings → Domains → Connect
  Domain` en Lovable.
- El script manual heredado es `npm run deploy` (`gh-pages -d dist`), una segunda
  ruta distinta del workflow de Pages.

La automatización de GitHub Pages sí está versionada; lo que no se verificó es
si Pages está habilitado en el remoto, cuál URL sirve hoy o si Lovable y un
dominio personalizado siguen activos. Confirmar proveedor y destino antes de
publicar.

## Stack conservado

Vite, TypeScript, React, shadcn-ui y Tailwind CSS.
