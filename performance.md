# Optimización y rendimiento

La optimización empieza midiendo. Evitá reescribir código basándote únicamente en intuiciones.

## Prácticas útiles

- Evitá loops que corran cada frame si no son necesarios.
- Usá esperas adaptativas cuando la tarea lo permita.
- No repitas consultas costosas si el resultado puede reutilizarse de forma segura.
- Limitá el trabajo realizado dentro de eventos frecuentes.
- Liberá entidades, referencias y recursos cuando ya no se necesiten.
- Medí el impacto con herramientas de profiling antes y después.

## Ejemplo: espera adaptativa

```lua
CreateThread(function()
    while true do
        local sleep = 1000

        -- Reemplazá esta condición por una comprobación real.
        local shouldCheckFrequently = false

        if shouldCheckFrequently then
            sleep = 0
        end

        Wait(sleep)
    end
end)
```

`Wait(0)` puede ser necesario para lógica que debe ejecutarse cada frame, pero no debe utilizarse automáticamente en cualquier loop.

## Proceso de diagnóstico

1. Reproducí el problema en condiciones controladas.
2. Identificá el recurso y la función implicados.
3. Medí el comportamiento antes del cambio.
4. Cambiá una cosa por vez.
5. Volvé a medir y comprobá que no se rompió la funcionalidad.

## Referencia

[Cfx.re Scripting Reference](https://docs.fivem.net/docs/scripting-reference/)
