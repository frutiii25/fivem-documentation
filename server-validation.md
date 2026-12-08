# Validación del lado servidor

La seguridad de un recurso depende de no confiar en datos controlados por el cliente.

## Principio básico

Un cliente puede modificar su propio entorno y disparar eventos de red. Por eso, el servidor debe validar cada solicitud antes de realizar una acción sensible.

## Ejemplo seguro de estructura

```lua
-- server.lua
local lastRequest = {}

RegisterNetEvent('example:request', function()
    local src = source

    -- Cooldown simple por jugador.
    local now = os.time()
    local previous = lastRequest[src] or 0

    if now - previous < 3 then
        return
    end

    lastRequest[src] = now

    -- Comprobar aquí permisos, estado, distancia y reglas del servidor.
    print(('Solicitud validada estructuralmente de %s'):format(src))
end)

AddEventHandler('playerDropped', function()
    lastRequest[source] = nil
end)
```

Este fragmento ilustra un cooldown básico, no un sistema completo de autorización. Las reglas reales dependen de la acción.

## Lista de verificación

Antes de aceptar una solicitud del cliente, preguntate:

- ¿Quién la está enviando? Usá `source` en el servidor.
- ¿Tiene permiso para hacerlo?
- ¿Está en el estado correcto?
- ¿Está dentro de la distancia permitida?
- ¿El objeto o jugador objetivo existe y es válido?
- ¿La cantidad o el valor está calculado/limitado por el servidor?
- ¿Puede repetirse abusivamente? Aplicá cooldown o límites.
- ¿Se registra la acción para auditoría cuando corresponde?

## Errores peligrosos

No hagas esto:

```lua
-- INSEGURO: el cliente decide cuánto dinero recibir.
RegisterNetEvent('bank:giveMoney', function(amount)
    -- AddMoney(source, amount)
end)
```

El servidor debe determinar la cantidad a partir de reglas y datos confiables, no aceptar el valor que envía el cliente.

## Referencia obligatoria

[Secure your events — Cfx.re](https://docs.fivem.net/docs/developers/server-security/)
