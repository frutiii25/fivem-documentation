# Callbacks y respuestas asíncronas

Un callback es una función que se entrega a otra función para que sea ejecutada posteriormente. En recursos FiveM, los callbacks suelen utilizarse para organizar respuestas asíncronas, pero el mecanismo concreto depende del recurso o framework.

## Callback local en Lua

```lua
local function calculateLater(value, callback)
    local result = value * 2
    callback(result)
end

calculateLater(21, function(result)
    print(('Resultado: %s'):format(result))
end)
```

## Comunicación cliente-servidor

No existe una única API universal de callbacks que debas asumir en todos los servidores. ESX, QBCore y bibliotecas independientes pueden ofrecer interfaces diferentes.

Antes de utilizar una API:
1. Identificá el framework y su versión.
2. Consultá su documentación oficial.
3. Confirmá si la llamada se realiza desde cliente o servidor.
4. Aplicá validación server-side a cualquier acción sensible.

## Consejo

Documentá el nombre de la función, argumentos, valor de retorno, contexto de ejecución y comportamiento ante errores.
