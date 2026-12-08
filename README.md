# Server-validated action

This example demonstrates a client request and a basic server-side cooldown.

## Install

1. Copy this folder into your server's `resources` directory.
2. Add `ensure server-validated-action` to `server.cfg`.
3. Run `/requestdemo` in-game.
4. Check the server console.

The server does not grant money, items, or permissions. It only logs a request after a simple cooldown. A real feature must also validate authorization, player state, target, distance, and all business rules server-side.
