# Cliente y servidor

En FiveM, los recursos pueden ejecutar código en distintos contextos.

## Cliente

El cliente se ejecuta en la máquina de cada jugador. Es apropiado para:

- Interfaz y controles locales.
- Efectos visuales y audio local.
- Consultar estado del juego disponible en el cliente.

El cliente no debe ser la autoridad final para dinero, inventario, permisos, recompensas o propiedad.

## Servidor

El servidor coordina el estado compartido y debe validar las acciones importantes. Es apropiado para:

- Validar solicitudes de jugadores.
- Consultar y modificar datos persistentes.
- Aplicar permisos y reglas de negocio.
- Coordinar eventos entre jugadores.

## Comunicación

Un patrón común es que el cliente solicite una acción mediante `TriggerServerEvent` y que el servidor valide antes de actuar.

```lua
-- client.lua
RegisterCommand('solicitar', function()
    TriggerServerEvent('demo:requestAction')
end, false)
```

```lua
-- server.lua
RegisterNetEvent('demo:requestAction', function()
    local src = source

    -- Validar permisos, estado y condiciones en el servidor.
    print(('Solicitud recibida de %s'):format(src))
end)
```

El ejemplo solo registra la solicitud. No concede dinero ni modifica inventario.

## Regla práctica

Todo dato enviado por el cliente debe considerarse manipulable. El servidor debe obtener por sí mismo la identidad del emisor y comprobar las condiciones necesarias.

## Referencias

- [Server events](https://docs.fivem.net/docs/scripting-manual/working-with-events/server-events/)
- [Secure your events](https://docs.fivem.net/docs/developers/server-security/)
