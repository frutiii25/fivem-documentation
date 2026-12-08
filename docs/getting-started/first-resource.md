# Tu primer recurso

Un recurso es un conjunto de archivos que FiveM puede iniciar, detener y reiniciar de forma independiente.

## 1. Crear la carpeta

Creá `resources/[local]/hello-fruti/`.

## 2. Crear `fxmanifest.lua`

```lua
fx_version 'cerulean'
game 'gta5'

author 'Tu nombre'
description 'Mi primer recurso de FiveM'
version '1.0.0'

client_script 'client.lua'
```

## 3. Crear `client.lua`

```lua
RegisterCommand('hola', function()
    print('Hola desde mi primer recurso de FiveM')
end, false)
```

## 4. Iniciar y probar

Agregá esta línea a `server.cfg`:

```cfg
ensure hello-fruti
```

Conectate al servidor y ejecutá `/hola` en el chat. El mensaje aparecerá en la consola F8 del cliente.

## ¿Qué hace cada parte?

- `RegisterCommand` registra un comando.
- `hola` es el nombre del comando.
- La función se ejecuta cuando el jugador lo utiliza.
- `false` indica que el comando no está restringido mediante ACE por esa opción.

Este ejemplo solo imprime un mensaje local. No realiza cambios de estado del servidor ni necesita un evento de red.

## Siguiente paso

Leé [Cliente y servidor](../development/client-server.md) antes de crear funciones que afecten a otros jugadores o datos del servidor.

## Referencia

[Creating your first script in Lua — Cfx.re](https://docs.fivem.net/docs/scripting-manual/introduction/creating-your-first-script/)
