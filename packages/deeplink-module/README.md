# deeplink-module

> [!NOTE]
> **Status: STABLE** — Production-ready; API is considered stable.

`@ledgerhq/wallet-api-deeplink-module` is a Wallet-API module that adds deep-link handling to Live apps embedded in Ledger Live. It allows web apps and DApps running inside the Ledger Live browser to trigger in-app navigation or actions by emitting deep-link URLs, which the host app then resolves.

## What it does

- Exposes a Wallet-API module interface for deep-link dispatch
- Lets DApps request navigation to specific screens inside Ledger Live (e.g. send, receive, swap) via a standardised URL scheme
- Decouples deep-link intent from platform routing so the same module works on desktop and mobile

## Key exports / concepts

- `DeeplinkModule` (exported from `index.ts`) — client module whose `open(url)` sends the `custom.deeplink.open` request
- `DeeplinkOpenParams` (from `types.ts`) — parameters of the request

## Usage context

A live app adds the module through `getCustomModule` and calls `open(url)`. Ledger Wallet does not import this package: it handles the `custom.deeplink.open` method on its side. The live app manifest must list `custom.deeplink.open` in its permissions.
