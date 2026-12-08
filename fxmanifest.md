# `fxmanifest.lua`

`fxmanifest.lua` es el manifiesto de un recurso. Se coloca en la raíz de la carpeta y declara metadatos, scripts, archivos de interfaz y dependencias.

## Ejemplo mínimo

```lua
fx_version 'cerulean'
game 'gta5'

client_script 'client.lua'
server_script 'server.lua'
```

## Directivas frecuentes

| Directiva | Uso |
|---|---|
| `fx_version` | Define la versión de funcionalidades del manifiesto. |
| `game` | Declara el juego objetivo, por ejemplo `gta5`. |
| `client_script` | Carga un script en el cliente. |
| `server_script` | Carga un script en el servidor. |
| `shared_script` | Carga un script en ambos contextos. |
| `ui_page` | Declara la página principal de NUI. |
| `files` | Incluye archivos en el packfile del recurso. |
| `dependency` / `dependencies` | Declara dependencias o requisitos. |

## Ejemplo con NUI

```lua
fx_version 'cerulean'
game 'gta5'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/app.js'
}

client_script 'client.lua'
```

## Errores comunes

- Nombrar el archivo `fxmanifest` sin la extensión `.lua`.
- Guardarlo dentro de una subcarpeta en vez de la raíz del recurso.
- Declarar una página NUI sin incluir los archivos necesarios.
- Declarar scripts con rutas incorrectas.
- Copiar directivas antiguas sin comprobar si siguen vigentes.

`lua54 'yes'` está obsoleto y ya no es necesario en el runtime actual, según la documentación de Cfx.re.

## Referencia

[Resource manifest — Cfx.re](https://docs.fivem.net/docs/scripting-reference/resource-manifest/resource-manifest/)
