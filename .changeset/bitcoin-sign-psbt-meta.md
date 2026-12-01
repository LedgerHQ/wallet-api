---
"@ledgerhq/wallet-api-core": minor
"@ledgerhq/wallet-api-client": minor
"@ledgerhq/wallet-api-server": minor
---

Accept an optional `meta` on `bitcoin.signPsbt`, as on `transaction.signRaw`. The server forwards it to the wallet handler, and the client takes it as a trailing parameter after `options`. A live app can then tag a PSBT request, e.g. with the `requestGroupId` that `custom.signature.cancel` uses. Requests without `meta` are unchanged. A host must upgrade core and server together: a server built against an older core strips `meta` silently.
