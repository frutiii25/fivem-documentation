# Integración con frameworks

Muchos servidores utilizan frameworks como ESX o QBCore para gestionar jugadores, trabajos, dinero, inventario y otros sistemas.

## No asumas una API universal

Los nombres de eventos, exports, objetos compartidos y callbacks pueden cambiar entre frameworks y versiones. No copies una llamada sin confirmar que corresponde a la versión instalada.

## Antes de integrar

1. Identificá el framework exacto y su versión.
2. Consultá su documentación y ejemplos oficiales.
3. Confirmá si la función debe ejecutarse en cliente o servidor.
4. Comprobá qué dependencias requiere el recurso.
5. Probá con un servidor de desarrollo.

## Diseño recomendado

Si querés soportar varios frameworks, aislá las diferencias detrás de una capa de adaptación propia. Por ejemplo, definí funciones internas como `GetPlayerJob` o `AddPlayerMoney` y conectalas a la API correspondiente mediante un adaptador específico.

No uses nombres de funciones ficticios como si fueran APIs reales. En esta guía no se publican llamadas específicas hasta verificar versión y fuente.

## Seguridad

Las operaciones económicas, de inventario y permisos deben ejecutarse y validarse en el servidor.
