# NUI: interfaces HTML, CSS y JavaScript

NUI permite mostrar interfaces web dentro de FiveM. Una página NUI se declara en `fxmanifest.lua` mediante `ui_page` y sus archivos deben incluirse en `files`.

## Estructura

```text
my-resource/
├── fxmanifest.lua
├── client.lua
└── html/
    ├── index.html
    ├── style.css
    └── app.js
```

## Manifiesto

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

## Recibir mensajes desde Lua

```lua
-- client.lua
SendNUIMessage({
    action = 'setVisible',
    visible = true
})
```

```javascript
// html/app.js
window.addEventListener('message', (event) => {
    const data = event.data;

    if (data.action === 'setVisible') {
        document.body.style.display = data.visible ? 'block' : 'none';
    }
});
```

## Buenas prácticas

- Validá los datos recibidos por la interfaz.
- No confíes en la NUI para autorizar acciones.
- Mantené separada la lógica de interfaz y la lógica de negocio.
- Liberá el foco del teclado/ratón cuando la interfaz se cierre.
- Incluí todos los archivos locales en el manifiesto.

## Depuración

La documentación de Cfx.re describe herramientas de depuración para NUI, incluido el acceso a DevTools cuando el juego está ejecutándose.

## Referencia

[Fullscreen NUI — Cfx.re](https://docs.fivem.net/docs/scripting-manual/nui-development/full-screen-nui/)
