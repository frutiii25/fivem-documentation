# FiveM Documentation

**Practical, community-driven documentation for FiveM developers.**

FiveM Documentation is an open-source learning resource focused on practical guides, safe development patterns, and small examples for the FiveM ecosystem. The initial edition is written in Spanish; contributions in English and other languages are welcome.

> This is an independent community project and is not affiliated with or endorsed by Cfx.re or Rockstar Games.

## What you'll find

- Getting started with FiveM resources and `fxmanifest.lua`
- Lua and CfxLua fundamentals
- Client/server architecture and event communication
- Server-side validation and event security
- NUI fundamentals
- Framework integration concepts (ESX and QBCore)
- Performance and debugging practices
- Small, standalone example resources

## Documentation

| Area | Guide |
|---|---|
| Primeros pasos | [Instalación y herramientas](docs/getting-started/installation.md) |
| Primeros pasos | [Tu primer recurso](docs/getting-started/first-resource.md) |
| Primeros pasos | [fxmanifest.lua](docs/getting-started/fxmanifest.md) |
| Lua | [Fundamentos de Lua](docs/lua/basics.md) |
| Desarrollo | [Cliente y servidor](docs/development/client-server.md) |
| Desarrollo | [Eventos](docs/development/events.md) |
| Desarrollo | [Callbacks](docs/development/callbacks.md) |
| Desarrollo | [NUI](docs/development/nui.md) |
| Frameworks | [Integración con frameworks](docs/frameworks/frameworks.md) |
| Rendimiento | [Optimización](docs/optimization/performance.md) |
| Seguridad | [Validación del lado servidor](docs/security/server-validation.md) |

## Examples

- [`basic-resource`](examples/basic-resource): resource mínimo con comando y mensaje.
- [`server-validated-action`](examples/server-validated-action): ejemplo didáctico de validación server-side.

## Quick start

1. Read [Instalación y herramientas](docs/getting-started/installation.md).
2. Follow [Tu primer recurso](docs/getting-started/first-resource.md).
3. Review [Seguridad](docs/security/server-validation.md) before accepting client input.

## Contributing

Issues and pull requests are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md). When documenting natives, events, or runtime behavior, include a link to the relevant official Cfx.re documentation and state the tested server/runtime version when possible.

## License

- Documentation: [CC BY 4.0](LICENSE-DOCS)
- Code examples: [MIT](LICENSE)

## Official references

- [Cfx.re Documentation](https://docs.fivem.net/docs/)
- [FiveM scripting reference](https://docs.fivem.net/docs/scripting-reference/)
- [CfxLua runtime](https://docs.fivem.net/docs/scripting-manual/runtimes/lua/)
- [Secure your events](https://docs.fivem.net/docs/developers/server-security/)
