# Instalación y herramientas

Esta guía reúne los requisitos habituales para empezar a crear recursos de FiveM. No reemplaza la guía oficial de instalación de un servidor.

## Necesitás

- Una instalación funcional de FXServer para probar recursos en un servidor propio o de desarrollo.
- Un editor de código, por ejemplo Visual Studio Code.
- Git para controlar versiones.
- Conocimientos básicos de archivos y carpetas.
- La documentación oficial de Cfx.re a mano.

## Organización recomendada

Los recursos se ubican dentro de la carpeta `resources` del directorio de datos del servidor. Una estructura habitual es:

```text
server-data/
└── resources/
    └── [local]/
        └── mi-primer-recurso/
            ├── fxmanifest.lua
            ├── client.lua
            └── server.lua
```

Las carpetas entre corchetes se utilizan como categorías. Cada recurso debe tener su propio `fxmanifest.lua`.

## Probar un recurso

1. Colocá la carpeta del recurso dentro de `resources`.
2. Agregá `ensure mi-primer-recurso` a `server.cfg`, o iniciá el recurso desde la consola.
3. Revisá la consola del servidor y la consola F8 del cliente.
4. Ante un error, copiá el mensaje completo y verificá archivo y línea.

## Buenas prácticas

- Desarrollá y probá primero en un servidor local o de staging.
- No publiques `server.cfg`, claves, tokens ni datos privados.
- Usá Git desde el primer cambio.
- Documentá dependencias y versiones.

## Referencias

- [Introducción a los recursos](https://docs.fivem.net/docs/scripting-manual/introduction/introduction-to-resources/)
- [Crear tu primer script en Lua](https://docs.fivem.net/docs/scripting-manual/introduction/creating-your-first-script/)
