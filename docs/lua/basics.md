# Fundamentos de Lua para FiveM

FiveM utiliza CfxLua, una versión modificada de Lua 5.4. Esta página cubre conceptos básicos; para detalles del lenguaje, consultá el manual oficial.

## Variables

```lua
local playerName = 'Fruti'
local playerCount = 32
local isReady = true
```

Preferí `local` salvo que necesites exponer deliberadamente un valor global.

## Condicionales

```lua
local hasPermission = false

if hasPermission then
    print('Acceso permitido')
else
    print('Acceso denegado')
end
```

## Funciones

```lua
local function greet(name)
    print(('Hola, %s'):format(name))
end

greet('desarrollador')
```

## Tablas

Las tablas sirven como arrays, diccionarios y estructuras de datos.

```lua
local player = {
    name = 'Alex',
    level = 5
}

print(player.name)
```

## Iteración

```lua
local jobs = { 'police', 'ambulance', 'mechanic' }

for index, job in ipairs(jobs) do
    print(index, job)
end
```

## Consejos

- Usá nombres descriptivos.
- Dividí responsabilidades en funciones pequeñas.
- Validá datos externos antes de utilizarlos.
- No confundas una variable local del cliente con un dato autoritativo del servidor.

## Referencias

- [CfxLua runtime](https://docs.fivem.net/docs/scripting-manual/runtimes/lua/)
- [Lua 5.4 reference manual](https://www.lua.org/manual/5.4/)
