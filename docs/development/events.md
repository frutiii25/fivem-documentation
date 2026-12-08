# Eventos

Los eventos permiten comunicar partes de un recurso y, cuando corresponde, cliente y servidor.

## Eventos locales

Usá `AddEventHandler` para escuchar eventos que deben permanecer dentro del mismo contexto.

```lua
AddEventHandler('demo:localMessage', function(message)
    print(message)
end)

TriggerEvent('demo:localMessage', 'Evento local')
```

## Eventos de red

Para registrar un evento que puede recibirse por red, usá `RegisterNetEvent`.

```lua
-- server.lua
RegisterNetEvent('demo:hello', function()
    local src = source
    print(('Hola, jugador %s'):format(src))
end)
```

Desde el cliente:

```lua
TriggerServerEvent('demo:hello')
```

## Seguridad

Registrar un evento como evento de red no lo vuelve confiable. Un usuario malicioso puede intentar disparar eventos desde su cliente.

- No aceptes del cliente cantidades de dinero como valor verdadero.
- No aceptes un identificador de jugador arbitrario para decidir quién recibe algo.
- Validá permisos, distancia, estado, cooldowns y límites en el servidor.
- Usá `AddEventHandler` para eventos que no necesitan exposición por red.

## Referencia

[Secure your events — Cfx.re](https://docs.fivem.net/docs/developers/server-security/)
