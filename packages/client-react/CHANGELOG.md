# @ledgerhq/wallet-api-client-react

## 1.4.40

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.19.1

## 1.4.39

### Patch Changes

- Updated dependencies [[`49583b5`](https://github.com/LedgerHQ/wallet-api/commit/49583b58a7c65ffee5e264696d75e5b2d0397ef2)]:
  - @ledgerhq/wallet-api-client@1.19.0

## 1.4.38

### Patch Changes

- Updated dependencies [[`719bde1`](https://github.com/LedgerHQ/wallet-api/commit/719bde166e6ed44ea7f9a1aede58da09b4a4760a)]:
  - @ledgerhq/wallet-api-client@1.18.0

## 1.4.37

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.17.1

## 1.4.36

### Patch Changes

- Updated dependencies [[`7f3b7e4`](https://github.com/LedgerHQ/wallet-api/commit/7f3b7e484844dcdcf12842dbf1e1454918d1ed9e)]:
  - @ledgerhq/wallet-api-client@1.17.0

## 1.4.35

### Patch Changes

- Updated dependencies [[`635d378`](https://github.com/LedgerHQ/wallet-api/commit/635d37883a26a82eb09743a1aa9f26975d8cd21e), [`e7278dd`](https://github.com/LedgerHQ/wallet-api/commit/e7278dd7b3c4596b6bf28c0b645f6aae186f6471)]:
  - @ledgerhq/wallet-api-client@1.16.0

## 1.4.34

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.15.3

## 1.4.33

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.15.2

## 1.4.32

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.15.1

## 1.4.31

### Patch Changes

- Updated dependencies [[`020cc67`](https://github.com/LedgerHQ/wallet-api/commit/020cc67e5cdc02e89cf98b1a72945da5e6ec72a5)]:
  - @ledgerhq/wallet-api-client@1.15.0

## 1.4.30

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.14.5

## 1.4.29

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.14.4

## 1.4.28

### Patch Changes

- [#569](https://github.com/LedgerHQ/wallet-api/pull/569) [`24131d2`](https://github.com/LedgerHQ/wallet-api/commit/24131d2a9cdc63e28ad3d82466006a348dd29439) Thanks [@Justkant](https://github.com/Justkant)! - chore(deps): upgrade core to zod 4, drop uuid, bump TypeScript to 6

  Bumps `zod` in `@ledgerhq/wallet-api-core` from `^3.22.4` to `^4.4.3` (latest
  v4). zod 4's type definitions require TypeScript >= 5.4, and because core
  re-exports zod schemas as part of its public API, every package that
  type-checks against core is bumped from TypeScript `^5.3.3` to `^6.0.3`. Each
  library `tsconfig.json` gains `ignoreDeprecations: "6.0"` (Node10 module
  resolution / baseUrl stay for now) and the build configs set an explicit
  `rootDir`.

  The previous repo-wide `zod@>=4.4.0 -> 4.3.6` override (added because
  nextra-theme-docs broke on zod 4.4.x) is removed in favour of a small
  `pnpm patch` that fixes the two underlying nextra schema bugs, so the whole
  monorepo now resolves a single zod 4.4.3.

  Also replaces the single `uuid` v4 usage in `RpcNode` with the native
  `crypto.randomUUID()`, removing the `uuid` and `@types/uuid` dependencies
  (uuid v14 is ESM-only and incompatible with the package's CommonJS build).
  Note: `crypto.randomUUID()` requires a secure context in browsers (HTTPS or
  `localhost`); `RpcNode.request` will throw if called over plain HTTP. This is
  consistent with wallet-api's dapp/wallet usage, which always runs over HTTPS.

- [#574](https://github.com/LedgerHQ/wallet-api/pull/574) [`abf28de`](https://github.com/LedgerHQ/wallet-api/commit/abf28de89ff02d930737e9a39566a5a5ff359b97) Thanks [@Justkant](https://github.com/Justkant)! - fix(client-react): create WalletAPIClient once in WalletAPIProvider

  `WalletAPIProvider` created its client inside a `useState` initializer. Because
  the `WalletAPIClient` constructor has a side effect — it registers itself on
  `transport.onMessage` — React strict mode's double-invocation constructed a
  second, discarded client whose constructor hijacked the transport. Responses
  were then routed to a client with no pending requests, throwing
  `no ongoingRequest`.

  The client is now instantiated exactly once via the ref "create once" pattern,
  so a single instance owns the transport even under strict mode.

- [#543](https://github.com/LedgerHQ/wallet-api/pull/543) [`98caac2`](https://github.com/LedgerHQ/wallet-api/commit/98caac28e8eb6ac0f92ab78817f70d24f972ce2c) Thanks [@Justkant](https://github.com/Justkant)! - Refresh package dependencies across the published wallet API packages.

- Updated dependencies [[`24131d2`](https://github.com/LedgerHQ/wallet-api/commit/24131d2a9cdc63e28ad3d82466006a348dd29439), [`98caac2`](https://github.com/LedgerHQ/wallet-api/commit/98caac28e8eb6ac0f92ab78817f70d24f972ce2c)]:
  - @ledgerhq/wallet-api-client@1.14.3

## 1.4.27

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.14.2

## 1.4.26

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.14.1

## 1.4.25

### Patch Changes

- Updated dependencies [[`d2ac4a3`](https://github.com/LedgerHQ/wallet-api/commit/d2ac4a339c308001fbbb13d3b2fcde7262be4c6c)]:
  - @ledgerhq/wallet-api-client@1.14.0

## 1.4.24

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.13.1

## 1.4.23

### Patch Changes

- Updated dependencies [[`d5ad3af`](https://github.com/LedgerHQ/wallet-api/commit/d5ad3af905b5661a579235493f9059f91117dc11)]:
  - @ledgerhq/wallet-api-client@1.13.0

## 1.4.22

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.12.6

## 1.4.21

### Patch Changes

- [#490](https://github.com/LedgerHQ/wallet-api/pull/490) [`59e6b33`](https://github.com/LedgerHQ/wallet-api/commit/59e6b33c106d965603b2e414aec9ebb387146414) Thanks [@Justkant](https://github.com/Justkant)! - chore: update some dependencies

- Updated dependencies [[`59e6b33`](https://github.com/LedgerHQ/wallet-api/commit/59e6b33c106d965603b2e414aec9ebb387146414)]:
  - @ledgerhq/wallet-api-client@1.12.5

## 1.4.20

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.12.4

## 1.4.19

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.12.3

## 1.4.18

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.12.2

## 1.4.17

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.12.1

## 1.4.16

### Patch Changes

- Updated dependencies [[`2bf8ae0`](https://github.com/LedgerHQ/wallet-api/commit/2bf8ae0f77e8b1be02ee8e6640c13812e8a6e0fc)]:
  - @ledgerhq/wallet-api-client@1.12.0

## 1.4.15

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.11.1

## 1.4.14

### Patch Changes

- Updated dependencies [[`788b32d`](https://github.com/LedgerHQ/wallet-api/commit/788b32d766a83edc7f399beeb8afe587fe5b0c5c)]:
  - @ledgerhq/wallet-api-client@1.11.0

## 1.4.13

### Patch Changes

- Updated dependencies [[`953988e`](https://github.com/LedgerHQ/wallet-api/commit/953988e15cf7ad36565c4f4254528a8b1c2f1c21)]:
  - @ledgerhq/wallet-api-client@1.10.0

## 1.4.12

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.9.1

## 1.4.11

### Patch Changes

- [#461](https://github.com/LedgerHQ/wallet-api/pull/461) [`0262070`](https://github.com/LedgerHQ/wallet-api/commit/0262070edfe6ccf91f56f26a11afbbc3d7dfa45a) Thanks [@pdeville-ledger](https://github.com/pdeville-ledger)! - Update peer dependency to include react 19

## 1.4.10

### Patch Changes

- Updated dependencies [[`8357fe5`](https://github.com/LedgerHQ/wallet-api/commit/8357fe5a98e4f97d9f2af81abecb58990468a01a)]:
  - @ledgerhq/wallet-api-client@1.9.0

## 1.4.9

### Patch Changes

- Updated dependencies [[`ebc8996`](https://github.com/LedgerHQ/wallet-api/commit/ebc8996e4646fa52410e68c19791c9f8e8b4f4bf)]:
  - @ledgerhq/wallet-api-client@1.8.0

## 1.4.8

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.7.5

## 1.4.7

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.7.4

## 1.4.6

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.7.3

## 1.4.5

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.7.2

## 1.4.4

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.7.1

## 1.4.3

### Patch Changes

- Updated dependencies [[`74647a4`](https://github.com/LedgerHQ/wallet-api/commit/74647a4fc01f7a50c0ed18ad4e341bb56c1c12aa)]:
  - @ledgerhq/wallet-api-client@1.7.0

## 1.4.2

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.6.2

## 1.4.1

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.6.1

## 1.4.0

### Minor Changes

- [#423](https://github.com/LedgerHQ/wallet-api/pull/423) [`1e0a402`](https://github.com/LedgerHQ/wallet-api/commit/1e0a402fe20fde241a3f118dc640593e775b664c) Thanks [@Justkant](https://github.com/Justkant)! - feat: add client prop to the react provider

  Allows to pass a user created client instead of creating it in the provider

## 1.3.12

### Patch Changes

- Updated dependencies [[`9261475`](https://github.com/LedgerHQ/wallet-api/commit/926147536eb309f2c19c90e9f7217e599fde2bf6)]:
  - @ledgerhq/wallet-api-client@1.6.0

## 1.3.11

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.5.11

## 1.3.10

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.5.10

## 1.3.9

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.5.9

## 1.3.8

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.5.8

## 1.3.7

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.5.7

## 1.3.6

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.5.6

## 1.3.5

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.5.5

## 1.3.4

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.5.4

## 1.3.3

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.5.3

## 1.3.2

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.5.2

## 1.3.1

### Patch Changes

- [#290](https://github.com/LedgerHQ/wallet-api/pull/290) [`d183e61`](https://github.com/LedgerHQ/wallet-api/commit/d183e61bd70b72a56d8fe293fcaaac0cd918bbbd) Thanks [@Justkant](https://github.com/Justkant)! - chore: scope all packages

- Updated dependencies [[`d183e61`](https://github.com/LedgerHQ/wallet-api/commit/d183e61bd70b72a56d8fe293fcaaac0cd918bbbd)]:
  - @ledgerhq/wallet-api-client@1.5.1

## 1.3.0

### Minor Changes

- [#278](https://github.com/LedgerHQ/wallet-api/pull/278) [`e7e609e`](https://github.com/LedgerHQ/wallet-api/commit/e7e609e23203357b1d31927c860e33a37bcae9a8) Thanks [@ComradeAERGO](https://github.com/ComradeAERGO)! - Support custom events in the wallet-api client and client-react

### Patch Changes

- Updated dependencies [[`e7e609e`](https://github.com/LedgerHQ/wallet-api/commit/e7e609e23203357b1d31927c860e33a37bcae9a8)]:
  - @ledgerhq/wallet-api-client@1.5.0

## 1.2.0

### Minor Changes

- [#274](https://github.com/LedgerHQ/wallet-api/pull/274) [`a466649`](https://github.com/LedgerHQ/wallet-api/commit/a4666492fe8312f8fdfca135e30afc5d34cae865) Thanks [@Justkant](https://github.com/Justkant)! - feat: improve custom handler types

### Patch Changes

- Updated dependencies [[`a466649`](https://github.com/LedgerHQ/wallet-api/commit/a4666492fe8312f8fdfca135e30afc5d34cae865), [`0bd66f5`](https://github.com/LedgerHQ/wallet-api/commit/0bd66f57e23e0f5704e2b780bd8e6eae7b1eba25)]:
  - @ledgerhq/wallet-api-client@1.4.0

## 1.1.3

### Patch Changes

- Updated dependencies [[`746a6ab`](https://github.com/LedgerHQ/wallet-api/commit/746a6ab9e2e826625d41d5df3d516ffe30b3941d)]:
  - @ledgerhq/wallet-api-client@1.3.0

## 1.1.2

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.2.1

## 1.1.1

### Patch Changes

- [#242](https://github.com/LedgerHQ/wallet-api/pull/242) [`51e0687`](https://github.com/LedgerHQ/wallet-api/commit/51e0687bdaab89d14300dda4f0b7d6f0bc950031) Thanks [@Justkant](https://github.com/Justkant)! - fix(client-react): make provider's logger prop optional

## 1.1.0

### Minor Changes

- [#237](https://github.com/LedgerHQ/wallet-api/pull/237) [`f897a3d`](https://github.com/LedgerHQ/wallet-api/commit/f897a3dd0553a02e3fd8358098de2ac9c6b7d73c) Thanks [@Justkant](https://github.com/Justkant)! - feat: add custom handlers support

### Patch Changes

- Updated dependencies [[`f897a3d`](https://github.com/LedgerHQ/wallet-api/commit/f897a3dd0553a02e3fd8358098de2ac9c6b7d73c)]:
  - @ledgerhq/wallet-api-client@1.2.0

## 1.0.4

### Patch Changes

- Updated dependencies [[`f1b8f8c`](https://github.com/LedgerHQ/wallet-api/commit/f1b8f8c51689885cc0f9b8ff29f38c25392e095e)]:
  - @ledgerhq/wallet-api-client@1.1.0

## 1.0.3

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.0.3

## 1.0.2

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@1.0.2

## 1.0.1

### Patch Changes

- [#206](https://github.com/LedgerHQ/wallet-api/pull/206) [`a863980`](https://github.com/LedgerHQ/wallet-api/commit/a8639807c69bd31113d820275ffb27d5b3ef6a8e) Thanks [@Justkant](https://github.com/Justkant)! - fix: missing baseUrl for prod tsconfig

- Updated dependencies [[`a863980`](https://github.com/LedgerHQ/wallet-api/commit/a8639807c69bd31113d820275ffb27d5b3ef6a8e)]:
  - @ledgerhq/wallet-api-client@1.0.1

## 1.0.0

### Major Changes

- [#199](https://github.com/LedgerHQ/wallet-api/pull/199) [`9dd2fe3`](https://github.com/LedgerHQ/wallet-api/commit/9dd2fe3bec50c0856fe1ca761fa229bf67e9c386) Thanks [@ComradeAERGO](https://github.com/ComradeAERGO)! - Releasing Wallet API v1.0

### Patch Changes

- Updated dependencies [[`9dd2fe3`](https://github.com/LedgerHQ/wallet-api/commit/9dd2fe3bec50c0856fe1ca761fa229bf67e9c386), [`34dad9f`](https://github.com/LedgerHQ/wallet-api/commit/34dad9fa26e0b6cb947cfc2544d63841abdda443)]:
  - @ledgerhq/wallet-api-client@1.0.0

## 0.2.1

### Patch Changes

- Updated dependencies []:
  - @ledgerhq/wallet-api-client@0.15.5

## 0.2.0

### Minor Changes

- [#165](https://github.com/LedgerHQ/wallet-api/pull/165) [`ffcd45f`](https://github.com/LedgerHQ/wallet-api/commit/ffcd45ff262ebd7f91d52f1614932840af601340) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - removed useless throw in read only hooks

### Patch Changes

- Updated dependencies [[`524f96b`](https://github.com/LedgerHQ/wallet-api/commit/524f96bb0faba8238be546b96271689ea70b3d16)]:
  - @ledgerhq/wallet-api-client@0.15.4

## 0.1.1

### Patch Changes

- [#150](https://github.com/LedgerHQ/wallet-api/pull/150) [`233ca26`](https://github.com/LedgerHQ/wallet-api/commit/233ca26d990487b82ab97c624d77ae3bef96103c) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Added client-react hook library
