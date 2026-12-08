# @ledgerhq/wallet-api-simulator

## 2.4.5

### Patch Changes

- Updated dependencies [[`e77e422`](https://github.com/LedgerHQ/wallet-api/commit/e77e4224b58038220b2f0f9ba25ffa906c266a69)]:
  - @ledgerhq/wallet-api-core@2.6.0
  - @ledgerhq/wallet-api-client@1.19.1
  - @ledgerhq/wallet-api-server@3.8.1

## 2.4.4

### Patch Changes

- Updated dependencies [[`49583b5`](https://github.com/LedgerHQ/wallet-api/commit/49583b58a7c65ffee5e264696d75e5b2d0397ef2)]:
  - @ledgerhq/wallet-api-core@2.5.0
  - @ledgerhq/wallet-api-client@1.19.0
  - @ledgerhq/wallet-api-server@3.8.0

## 2.4.3

### Patch Changes

- Updated dependencies [[`719bde1`](https://github.com/LedgerHQ/wallet-api/commit/719bde166e6ed44ea7f9a1aede58da09b4a4760a)]:
  - @ledgerhq/wallet-api-core@2.4.0
  - @ledgerhq/wallet-api-client@1.18.0
  - @ledgerhq/wallet-api-server@3.7.0

## 2.4.2

### Patch Changes

- Updated dependencies [[`a1ada16`](https://github.com/LedgerHQ/wallet-api/commit/a1ada1654f1c4c4603f1bf80159df69a365c7626)]:
  - @ledgerhq/wallet-api-core@2.3.0
  - @ledgerhq/wallet-api-client@1.17.1
  - @ledgerhq/wallet-api-server@3.6.1

## 2.4.1

### Patch Changes

- Updated dependencies [[`7f3b7e4`](https://github.com/LedgerHQ/wallet-api/commit/7f3b7e484844dcdcf12842dbf1e1454918d1ed9e)]:
  - @ledgerhq/wallet-api-core@2.2.0
  - @ledgerhq/wallet-api-client@1.17.0
  - @ledgerhq/wallet-api-server@3.6.0

## 2.4.0

### Minor Changes

- [#612](https://github.com/LedgerHQ/wallet-api/pull/612) [`635d378`](https://github.com/LedgerHQ/wallet-api/commit/635d37883a26a82eb09743a1aa9f26975d8cd21e) Thanks [@CremaFR](https://github.com/CremaFR)! - Add `account.getMaxSpendable({ accountId }) -> { maxSpendable }`. The wallet returns the single-transaction send-max heuristic for one account (atomic amount as a string). Hosts that do not implement the method reject with "not implemented".

### Patch Changes

- [#609](https://github.com/LedgerHQ/wallet-api/pull/609) [`e7278dd`](https://github.com/LedgerHQ/wallet-api/commit/e7278dd7b3c4596b6bf28c0b645f6aae186f6471) Thanks [@gre-ledger](https://github.com/gre-ledger)! - chore(deps): bump @ledgerhq/hw-transport to 6.36.0 and drop its patch

  `@ledgerhq/hw-transport` moved out of the `ledger-live` monorepo into the new
  `LedgerHQ/ts-libs` monorepo and was republished from there as `6.36.0` with no
  API change. It pulls `@ledgerhq/devices` `8.18.0` and `@ledgerhq/logs` `6.19.0`.

  The `@ledgerhq/hw-transport@6.35.3` patch is removed: it existed only to retype
  `Transport._events` from `EventEmitter<[never]>` to a plain `EventEmitter` so
  `tsc` declaration emit would pass under `@types/node` 25. `6.36.0` ships
  `EventEmitter<any>`, which satisfies the `EventMap` constraint on its own.

- Updated dependencies [[`635d378`](https://github.com/LedgerHQ/wallet-api/commit/635d37883a26a82eb09743a1aa9f26975d8cd21e), [`e7278dd`](https://github.com/LedgerHQ/wallet-api/commit/e7278dd7b3c4596b6bf28c0b645f6aae186f6471)]:
  - @ledgerhq/wallet-api-core@2.1.0
  - @ledgerhq/wallet-api-client@1.16.0
  - @ledgerhq/wallet-api-server@3.5.0

## 2.3.3

### Patch Changes

- [#598](https://github.com/LedgerHQ/wallet-api/pull/598) [`916d7a3`](https://github.com/LedgerHQ/wallet-api/commit/916d7a398ef0dc656e7c5af06524639b20f73b32) Thanks [@gre-ledger](https://github.com/gre-ledger)! - chore: remove @ledgerhq/errors dependency

- Updated dependencies [[`627126a`](https://github.com/LedgerHQ/wallet-api/commit/627126a514af9d114d8f0e9cdec87bc00dfdb9e4), [`916d7a3`](https://github.com/LedgerHQ/wallet-api/commit/916d7a398ef0dc656e7c5af06524639b20f73b32)]:
  - @ledgerhq/wallet-api-core@2.0.0
  - @ledgerhq/wallet-api-client@1.15.3
  - @ledgerhq/wallet-api-server@3.4.3

## 2.3.2

### Patch Changes

- Updated dependencies [[`ebf82d2`](https://github.com/LedgerHQ/wallet-api/commit/ebf82d221270668faead89c5d7981f69f4dfbf88)]:
  - @ledgerhq/wallet-api-core@1.35.0
  - @ledgerhq/wallet-api-client@1.15.2
  - @ledgerhq/wallet-api-server@3.4.2

## 2.3.1

### Patch Changes

- Updated dependencies [[`b567a77`](https://github.com/LedgerHQ/wallet-api/commit/b567a772b43c08e54bb5ed63b125256119888dbd)]:
  - @ledgerhq/wallet-api-core@1.34.0
  - @ledgerhq/wallet-api-client@1.15.1
  - @ledgerhq/wallet-api-server@3.4.1

## 2.3.0

### Minor Changes

- [#587](https://github.com/LedgerHQ/wallet-api/pull/587) [`020cc67`](https://github.com/LedgerHQ/wallet-api/commit/020cc67e5cdc02e89cf98b1a72945da5e6ec72a5) Thanks [@lysyi3m](https://github.com/lysyi3m)! - Add `account.getPublicKey({ accountId, derivationPath? }) -> { publicKey }`. The wallet resolves the key per family in its native encoding (e.g. base58 for Tezos); unsupported families reject with "not implemented".

  Deprecate `Account.publicKey` in favor of this method; the field is not populated by the wallet.

### Patch Changes

- Updated dependencies [[`020cc67`](https://github.com/LedgerHQ/wallet-api/commit/020cc67e5cdc02e89cf98b1a72945da5e6ec72a5)]:
  - @ledgerhq/wallet-api-core@1.33.0
  - @ledgerhq/wallet-api-client@1.15.0
  - @ledgerhq/wallet-api-server@3.4.0

## 2.2.7

### Patch Changes

- Updated dependencies [[`89a29dd`](https://github.com/LedgerHQ/wallet-api/commit/89a29ddf6556ca466d91429995d402f7a11cd381)]:
  - @ledgerhq/wallet-api-core@1.32.1
  - @ledgerhq/wallet-api-client@1.14.5
  - @ledgerhq/wallet-api-server@3.3.5

## 2.2.6

### Patch Changes

- Updated dependencies [[`98a87b4`](https://github.com/LedgerHQ/wallet-api/commit/98a87b41094be8951425edab4ff05dcaaf942554)]:
  - @ledgerhq/wallet-api-core@1.32.0
  - @ledgerhq/wallet-api-client@1.14.4
  - @ledgerhq/wallet-api-server@3.3.4

## 2.2.5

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

- [#543](https://github.com/LedgerHQ/wallet-api/pull/543) [`98caac2`](https://github.com/LedgerHQ/wallet-api/commit/98caac28e8eb6ac0f92ab78817f70d24f972ce2c) Thanks [@Justkant](https://github.com/Justkant)! - Refresh package dependencies across the published wallet API packages.

- Updated dependencies [[`24131d2`](https://github.com/LedgerHQ/wallet-api/commit/24131d2a9cdc63e28ad3d82466006a348dd29439), [`98caac2`](https://github.com/LedgerHQ/wallet-api/commit/98caac28e8eb6ac0f92ab78817f70d24f972ce2c)]:
  - @ledgerhq/wallet-api-core@1.31.1
  - @ledgerhq/wallet-api-client@1.14.3
  - @ledgerhq/wallet-api-server@3.3.3

## 2.2.4

### Patch Changes

- Updated dependencies [[`ac74ddb`](https://github.com/LedgerHQ/wallet-api/commit/ac74ddb4e8d2028db016a27642ea0a6233d80a06)]:
  - @ledgerhq/wallet-api-core@1.31.0
  - @ledgerhq/wallet-api-client@1.14.2
  - @ledgerhq/wallet-api-server@3.3.2

## 2.2.3

### Patch Changes

- Updated dependencies [[`7675a8f`](https://github.com/LedgerHQ/wallet-api/commit/7675a8fd9717016c04dd5eb1804a9590fa65252f)]:
  - @ledgerhq/wallet-api-core@1.30.1
  - @ledgerhq/wallet-api-client@1.14.1
  - @ledgerhq/wallet-api-server@3.3.1

## 2.2.2

### Patch Changes

- Updated dependencies [[`d2ac4a3`](https://github.com/LedgerHQ/wallet-api/commit/d2ac4a339c308001fbbb13d3b2fcde7262be4c6c)]:
  - @ledgerhq/wallet-api-core@1.30.0
  - @ledgerhq/wallet-api-client@1.14.0
  - @ledgerhq/wallet-api-server@3.3.0

## 2.2.1

### Patch Changes

- Updated dependencies [[`8b46ecf`](https://github.com/LedgerHQ/wallet-api/commit/8b46ecfb45f3c891c2704683a07653f5c3d0a686)]:
  - @ledgerhq/wallet-api-server@3.2.0
  - @ledgerhq/wallet-api-core@1.29.0
  - @ledgerhq/wallet-api-client@1.13.1

## 2.2.0

### Minor Changes

- [#515](https://github.com/LedgerHQ/wallet-api/pull/515) [`d5ad3af`](https://github.com/LedgerHQ/wallet-api/commit/d5ad3af905b5661a579235493f9059f91117dc11) Thanks [@Justkant](https://github.com/Justkant)! - feat(bitcoin): add `getAddresses` across wallet-api stack

  Introduce `bitcoin.getAddresses` end-to-end in core/client/server/simulator and tooling (types, handlers, permissions, command selector, and docs). Also fix server intention filtering so mixed requests keep supported `"payment"` intentions instead of dropping all results, with simulator tests covering unsupported and mixed intention cases.

### Patch Changes

- Updated dependencies [[`d5ad3af`](https://github.com/LedgerHQ/wallet-api/commit/d5ad3af905b5661a579235493f9059f91117dc11)]:
  - @ledgerhq/wallet-api-client@1.13.0
  - @ledgerhq/wallet-api-server@3.1.0
  - @ledgerhq/wallet-api-core@1.28.0

## 2.1.0

### Minor Changes

- [#496](https://github.com/LedgerHQ/wallet-api/pull/496) [`e6054db`](https://github.com/LedgerHQ/wallet-api/commit/e6054db30924e32094ce8e2e63199920a874f63e) Thanks [@Justkant](https://github.com/Justkant)! - feat: add debug option to SimulatorProfile and conditionally log messages

## 2.0.2

### Patch Changes

- Updated dependencies [[`2cb66fc`](https://github.com/LedgerHQ/wallet-api/commit/2cb66fc8f9432353723ce050bf00093e5b0523f0)]:
  - @ledgerhq/wallet-api-server@3.0.0

## 2.0.1

### Patch Changes

- Updated dependencies [[`9ceb848`](https://github.com/LedgerHQ/wallet-api/commit/9ceb84854c481e35a9120ef81eeee70f01096dbf)]:
  - @ledgerhq/wallet-api-core@1.27.0
  - @ledgerhq/wallet-api-client@1.12.6
  - @ledgerhq/wallet-api-server@2.0.1

## 2.0.0

### Major Changes

- [#490](https://github.com/LedgerHQ/wallet-api/pull/490) [`59e6b33`](https://github.com/LedgerHQ/wallet-api/commit/59e6b33c106d965603b2e414aec9ebb387146414) Thanks [@Justkant](https://github.com/Justkant)! - refactor(simulator): adapt to new server architecture without RxJS
  - Remove RxJS dependency from simulator package
  - Update SimulatorProfile type to remove accounts and currencies arrays
  - Implement account.list and currency.list handlers in standard profile
  - Update account.request handler to filter accounts directly instead of using observables
  - Remove observable subscriptions from profile application logic
  - Simplify helper functions by removing setAccounts and setCurrencies calls

### Patch Changes

- Updated dependencies [[`59e6b33`](https://github.com/LedgerHQ/wallet-api/commit/59e6b33c106d965603b2e414aec9ebb387146414), [`59e6b33`](https://github.com/LedgerHQ/wallet-api/commit/59e6b33c106d965603b2e414aec9ebb387146414)]:
  - @ledgerhq/wallet-api-client@1.12.5
  - @ledgerhq/wallet-api-core@1.26.1
  - @ledgerhq/wallet-api-server@2.0.0

## 1.2.21

### Patch Changes

- [#488](https://github.com/LedgerHQ/wallet-api/pull/488) [`8def87c`](https://github.com/LedgerHQ/wallet-api/commit/8def87ca3591a73d5328cf312078d41b6064b520) Thanks [@hhumphrey-ledger](https://github.com/hhumphrey-ledger)! - Updated address id in standard profiles

## 1.2.20

### Patch Changes

- Updated dependencies [[`142e031`](https://github.com/LedgerHQ/wallet-api/commit/142e0318bff2a313dee30ac8a6fa6d1d50f37dbf)]:
  - @ledgerhq/wallet-api-core@1.26.0
  - @ledgerhq/wallet-api-client@1.12.4
  - @ledgerhq/wallet-api-server@1.13.4

## 1.2.19

### Patch Changes

- Updated dependencies [[`f6f5cd3`](https://github.com/LedgerHQ/wallet-api/commit/f6f5cd39730bcfd7ef2f89b98eb543342a509621)]:
  - @ledgerhq/wallet-api-core@1.25.0
  - @ledgerhq/wallet-api-client@1.12.3
  - @ledgerhq/wallet-api-server@1.13.3

## 1.2.18

### Patch Changes

- Updated dependencies [[`38988e6`](https://github.com/LedgerHQ/wallet-api/commit/38988e60159a7b374175e6c73b197c314c2701e5)]:
  - @ledgerhq/wallet-api-core@1.24.2
  - @ledgerhq/wallet-api-client@1.12.2
  - @ledgerhq/wallet-api-server@1.13.2

## 1.2.17

### Patch Changes

- Updated dependencies [[`9200102`](https://github.com/LedgerHQ/wallet-api/commit/9200102857a09d9d6c8dd32bcfce8a567c1c79bd)]:
  - @ledgerhq/wallet-api-core@1.24.1
  - @ledgerhq/wallet-api-client@1.12.1
  - @ledgerhq/wallet-api-server@1.13.1

## 1.2.16

### Patch Changes

- Updated dependencies [[`2bf8ae0`](https://github.com/LedgerHQ/wallet-api/commit/2bf8ae0f77e8b1be02ee8e6640c13812e8a6e0fc)]:
  - @ledgerhq/wallet-api-client@1.12.0

## 1.2.15

### Patch Changes

- Updated dependencies [[`95eb6be`](https://github.com/LedgerHQ/wallet-api/commit/95eb6be76bf3adadab49248760943d5836ecb78d), [`8db2ee4`](https://github.com/LedgerHQ/wallet-api/commit/8db2ee4a720541996533bf0d9165cf4cba292a49)]:
  - @ledgerhq/wallet-api-server@1.13.0
  - @ledgerhq/wallet-api-core@1.24.0
  - @ledgerhq/wallet-api-client@1.11.1

## 1.2.14

### Patch Changes

- Updated dependencies [[`788b32d`](https://github.com/LedgerHQ/wallet-api/commit/788b32d766a83edc7f399beeb8afe587fe5b0c5c)]:
  - @ledgerhq/wallet-api-client@1.11.0
  - @ledgerhq/wallet-api-server@1.12.0
  - @ledgerhq/wallet-api-core@1.23.0

## 1.2.13

### Patch Changes

- Updated dependencies [[`953988e`](https://github.com/LedgerHQ/wallet-api/commit/953988e15cf7ad36565c4f4254528a8b1c2f1c21)]:
  - @ledgerhq/wallet-api-client@1.10.0
  - @ledgerhq/wallet-api-server@1.11.0
  - @ledgerhq/wallet-api-core@1.22.0

## 1.2.12

### Patch Changes

- Updated dependencies [[`1256bea`](https://github.com/LedgerHQ/wallet-api/commit/1256bea58a00babd06c510d20f7b14aa6e35c891)]:
  - @ledgerhq/wallet-api-core@1.21.1
  - @ledgerhq/wallet-api-client@1.9.1
  - @ledgerhq/wallet-api-server@1.10.1

## 1.2.11

### Patch Changes

- Updated dependencies [[`8357fe5`](https://github.com/LedgerHQ/wallet-api/commit/8357fe5a98e4f97d9f2af81abecb58990468a01a)]:
  - @ledgerhq/wallet-api-client@1.9.0
  - @ledgerhq/wallet-api-server@1.10.0
  - @ledgerhq/wallet-api-core@1.21.0

## 1.2.10

### Patch Changes

- Updated dependencies [[`ebc8996`](https://github.com/LedgerHQ/wallet-api/commit/ebc8996e4646fa52410e68c19791c9f8e8b4f4bf)]:
  - @ledgerhq/wallet-api-client@1.8.0
  - @ledgerhq/wallet-api-server@1.9.0
  - @ledgerhq/wallet-api-core@1.20.0

## 1.2.9

### Patch Changes

- Updated dependencies [[`3d5a3ec`](https://github.com/LedgerHQ/wallet-api/commit/3d5a3ec46499ae93c94d7c3a423ece402741d002)]:
  - @ledgerhq/wallet-api-core@1.19.1
  - @ledgerhq/wallet-api-client@1.7.5
  - @ledgerhq/wallet-api-server@1.8.5

## 1.2.8

### Patch Changes

- Updated dependencies [[`8206dac`](https://github.com/LedgerHQ/wallet-api/commit/8206dac5ec44a7cc259fdebdc04248364915b68f)]:
  - @ledgerhq/wallet-api-core@1.19.0
  - @ledgerhq/wallet-api-client@1.7.4
  - @ledgerhq/wallet-api-server@1.8.4

## 1.2.7

### Patch Changes

- Updated dependencies [[`38a17e0`](https://github.com/LedgerHQ/wallet-api/commit/38a17e07e1ecfb33c04a732842b415694e7475a9)]:
  - @ledgerhq/wallet-api-core@1.18.0
  - @ledgerhq/wallet-api-client@1.7.3
  - @ledgerhq/wallet-api-server@1.8.3

## 1.2.6

### Patch Changes

- Updated dependencies [[`435319e`](https://github.com/LedgerHQ/wallet-api/commit/435319e3502f774aa26431da1d1304e48276841e)]:
  - @ledgerhq/wallet-api-core@1.17.1
  - @ledgerhq/wallet-api-client@1.7.2
  - @ledgerhq/wallet-api-server@1.8.2

## 1.2.5

### Patch Changes

- Updated dependencies [[`0366a27`](https://github.com/LedgerHQ/wallet-api/commit/0366a27fcc47d1eddd2b840904900a8437abed3f)]:
  - @ledgerhq/wallet-api-core@1.17.0
  - @ledgerhq/wallet-api-client@1.7.1
  - @ledgerhq/wallet-api-server@1.8.1

## 1.2.4

### Patch Changes

- Updated dependencies [[`74647a4`](https://github.com/LedgerHQ/wallet-api/commit/74647a4fc01f7a50c0ed18ad4e341bb56c1c12aa)]:
  - @ledgerhq/wallet-api-client@1.7.0
  - @ledgerhq/wallet-api-core@1.16.0
  - @ledgerhq/wallet-api-server@1.8.0

## 1.2.3

### Patch Changes

- Updated dependencies [[`4ed8d9a`](https://github.com/LedgerHQ/wallet-api/commit/4ed8d9a8b0747593374dd90a762e924494151c0e)]:
  - @ledgerhq/wallet-api-core@1.15.0
  - @ledgerhq/wallet-api-client@1.6.2
  - @ledgerhq/wallet-api-server@1.7.2

## 1.2.2

### Patch Changes

- Updated dependencies [[`9724dce`](https://github.com/LedgerHQ/wallet-api/commit/9724dcea7c73da3cdf71e3b994f1d08d6078adf3)]:
  - @ledgerhq/wallet-api-core@1.14.0
  - @ledgerhq/wallet-api-client@1.6.1
  - @ledgerhq/wallet-api-server@1.7.1

## 1.2.1

### Patch Changes

- Updated dependencies [[`808985d`](https://github.com/LedgerHQ/wallet-api/commit/808985d7a4a8ca22f3675f25519794cae54658dc)]:
  - @ledgerhq/wallet-api-server@1.7.0

## 1.2.0

### Minor Changes

- [#393](https://github.com/LedgerHQ/wallet-api/pull/393) [`9261475`](https://github.com/LedgerHQ/wallet-api/commit/926147536eb309f2c19c90e9f7217e599fde2bf6) Thanks [@Justkant](https://github.com/Justkant)! - feat: add bitcoin.getAddress and bitcoin.getPublicKey

### Patch Changes

- Updated dependencies [[`9261475`](https://github.com/LedgerHQ/wallet-api/commit/926147536eb309f2c19c90e9f7217e599fde2bf6)]:
  - @ledgerhq/wallet-api-client@1.6.0
  - @ledgerhq/wallet-api-server@1.6.0
  - @ledgerhq/wallet-api-core@1.13.0

## 1.1.17

### Patch Changes

- Updated dependencies [[`d7910f0`](https://github.com/LedgerHQ/wallet-api/commit/d7910f0c0ca983862610ee6982cd7a98f260d6a7)]:
  - @ledgerhq/wallet-api-core@1.12.0
  - @ledgerhq/wallet-api-client@1.5.11
  - @ledgerhq/wallet-api-server@1.5.12

## 1.1.16

### Patch Changes

- Updated dependencies [[`46007fc`](https://github.com/LedgerHQ/wallet-api/commit/46007fc924eb0497344a5f3c5f0eb751e1ef5322)]:
  - @ledgerhq/wallet-api-core@1.11.0
  - @ledgerhq/wallet-api-client@1.5.10
  - @ledgerhq/wallet-api-server@1.5.11

## 1.1.15

### Patch Changes

- Updated dependencies [[`a738747`](https://github.com/LedgerHQ/wallet-api/commit/a7387476e6fc071927152417ad16f6fdd1433f35), [`11a705f`](https://github.com/LedgerHQ/wallet-api/commit/11a705fa42ecf0f17234bbf536a7e7b8254aeed9), [`c456f57`](https://github.com/LedgerHQ/wallet-api/commit/c456f57340bc2a24ccb3170b599312134df6ba99)]:
  - @ledgerhq/wallet-api-core@1.10.1
  - @ledgerhq/wallet-api-server@1.5.10
  - @ledgerhq/wallet-api-client@1.5.9

## 1.1.14

### Patch Changes

- Updated dependencies [[`2f325fe`](https://github.com/LedgerHQ/wallet-api/commit/2f325fe0b4e13b209af9eced302c383483d8eee3), [`091cf53`](https://github.com/LedgerHQ/wallet-api/commit/091cf534f5637f37789877bcdba34a2dec7d6c5d), [`a2af615`](https://github.com/LedgerHQ/wallet-api/commit/a2af615eb368cd17511a37f296a5c8e1910a144e)]:
  - @ledgerhq/wallet-api-core@1.10.0
  - @ledgerhq/wallet-api-client@1.5.8
  - @ledgerhq/wallet-api-server@1.5.9

## 1.1.13

### Patch Changes

- Updated dependencies [[`0719773`](https://github.com/LedgerHQ/wallet-api/commit/0719773948ef4e754fdcee179f094539a3edc31b)]:
  - @ledgerhq/wallet-api-core@1.9.0
  - @ledgerhq/wallet-api-client@1.5.7
  - @ledgerhq/wallet-api-server@1.5.8

## 1.1.12

### Patch Changes

- Updated dependencies [[`1f5bd03`](https://github.com/LedgerHQ/wallet-api/commit/1f5bd03406bd0648685e46753089f32af7837269)]:
  - @ledgerhq/wallet-api-core@1.8.0
  - @ledgerhq/wallet-api-client@1.5.6
  - @ledgerhq/wallet-api-server@1.5.7

## 1.1.11

### Patch Changes

- [#315](https://github.com/LedgerHQ/wallet-api/pull/315) [`6883a33`](https://github.com/LedgerHQ/wallet-api/commit/6883a33467bb087be8ca3f35252ca9ed5f3aaa0a) Thanks [@Justkant](https://github.com/Justkant)! - fix: use Map to avoid prototype-polluting assignment

- [#317](https://github.com/LedgerHQ/wallet-api/pull/317) [`50f0d3e`](https://github.com/LedgerHQ/wallet-api/commit/50f0d3e1d0159d41132fed20445697c678eb9503) Thanks [@Justkant](https://github.com/Justkant)! - fix: remove `@ledgerhq/hw-transport-http` that uses an old axios version

## 1.1.10

### Patch Changes

- Updated dependencies [[`e1c2efa`](https://github.com/LedgerHQ/wallet-api/commit/e1c2efaa103d05b57d06c40897490cbf21394c57)]:
  - @ledgerhq/wallet-api-core@1.7.2
  - @ledgerhq/wallet-api-client@1.5.5
  - @ledgerhq/wallet-api-server@1.5.6

## 1.1.9

### Patch Changes

- [#308](https://github.com/LedgerHQ/wallet-api/pull/308) [`25305e8`](https://github.com/LedgerHQ/wallet-api/commit/25305e8153fc0ad534be41839e5e76411731d8a2) Thanks [@Justkant](https://github.com/Justkant)! - fix(simulator): remove process usage

  bumping picomatch to remove process usage
  refactor device simulator profile to remove process usage

- Updated dependencies [[`25305e8`](https://github.com/LedgerHQ/wallet-api/commit/25305e8153fc0ad534be41839e5e76411731d8a2)]:
  - @ledgerhq/wallet-api-server@1.5.5

## 1.1.8

### Patch Changes

- Updated dependencies [[`181edfd`](https://github.com/LedgerHQ/wallet-api/commit/181edfd78d43bba156919afedd2b12b4e3e24290)]:
  - @ledgerhq/wallet-api-core@1.7.1
  - @ledgerhq/wallet-api-client@1.5.4
  - @ledgerhq/wallet-api-server@1.5.4

## 1.1.7

### Patch Changes

- Updated dependencies [[`5fabdc6`](https://github.com/LedgerHQ/wallet-api/commit/5fabdc62fb10fae8e55b2a3f5a802feff9bd5911)]:
  - @ledgerhq/wallet-api-core@1.7.0
  - @ledgerhq/wallet-api-client@1.5.3
  - @ledgerhq/wallet-api-server@1.5.3

## 1.1.6

### Patch Changes

- Updated dependencies [[`6f98647`](https://github.com/LedgerHQ/wallet-api/commit/6f986478bb04901fa5eb3828a2f3b9c0953d2b1a)]:
  - @ledgerhq/wallet-api-server@1.5.2
  - @ledgerhq/wallet-api-core@1.6.2
  - @ledgerhq/wallet-api-client@1.5.2

## 1.1.5

### Patch Changes

- [#290](https://github.com/LedgerHQ/wallet-api/pull/290) [`d183e61`](https://github.com/LedgerHQ/wallet-api/commit/d183e61bd70b72a56d8fe293fcaaac0cd918bbbd) Thanks [@Justkant](https://github.com/Justkant)! - chore: scope all packages

- Updated dependencies [[`d183e61`](https://github.com/LedgerHQ/wallet-api/commit/d183e61bd70b72a56d8fe293fcaaac0cd918bbbd)]:
  - @ledgerhq/wallet-api-client@1.5.1
  - @ledgerhq/wallet-api-server@1.5.1
  - @ledgerhq/wallet-api-core@1.6.1

## 1.1.4

### Patch Changes

- Updated dependencies [[`51b9152`](https://github.com/LedgerHQ/wallet-api/commit/51b91524dd1f7142810009b88384aca299372122), [`e7e609e`](https://github.com/LedgerHQ/wallet-api/commit/e7e609e23203357b1d31927c860e33a37bcae9a8), [`e7e609e`](https://github.com/LedgerHQ/wallet-api/commit/e7e609e23203357b1d31927c860e33a37bcae9a8), [`e7e609e`](https://github.com/LedgerHQ/wallet-api/commit/e7e609e23203357b1d31927c860e33a37bcae9a8)]:
  - @ledgerhq/wallet-api-core@1.6.0
  - @ledgerhq/wallet-api-client@1.5.0
  - @ledgerhq/wallet-api-server@1.5.0

## 1.1.3

### Patch Changes

- [#270](https://github.com/LedgerHQ/wallet-api/pull/270) [`0bd66f5`](https://github.com/LedgerHQ/wallet-api/commit/0bd66f57e23e0f5704e2b780bd8e6eae7b1eba25) Thanks [@Wozacosta](https://github.com/Wozacosta)! - allow empty (void) values to be returned by the RPCNode requests

- Updated dependencies [[`a466649`](https://github.com/LedgerHQ/wallet-api/commit/a4666492fe8312f8fdfca135e30afc5d34cae865), [`6a5771c`](https://github.com/LedgerHQ/wallet-api/commit/6a5771c0ec0349f68f8be1c07d6adfce2a418a25), [`e6da3b3`](https://github.com/LedgerHQ/wallet-api/commit/e6da3b3712f039b36b7595f055775c71b0aa14ca), [`0bd66f5`](https://github.com/LedgerHQ/wallet-api/commit/0bd66f57e23e0f5704e2b780bd8e6eae7b1eba25), [`0eda7fa`](https://github.com/LedgerHQ/wallet-api/commit/0eda7fa899e9405eec46fa55cf8ea986d1b14484)]:
  - @ledgerhq/wallet-api-client@1.4.0
  - @ledgerhq/wallet-api-core@1.5.0
  - @ledgerhq/wallet-api-server@1.4.1

## 1.1.2

### Patch Changes

- Updated dependencies [[`746a6ab`](https://github.com/LedgerHQ/wallet-api/commit/746a6ab9e2e826625d41d5df3d516ffe30b3941d)]:
  - @ledgerhq/wallet-api-client@1.3.0
  - @ledgerhq/wallet-api-server@1.4.0
  - @ledgerhq/wallet-api-core@1.4.0

## 1.1.1

### Patch Changes

- Updated dependencies [[`2cb974c`](https://github.com/LedgerHQ/wallet-api/commit/2cb974c0e6ed4ed3c6a707cbf27b6a8ff12c5ca1)]:
  - @ledgerhq/wallet-api-core@1.3.1
  - @ledgerhq/wallet-api-client@1.2.1
  - @ledgerhq/wallet-api-server@1.3.1

## 1.1.0

### Minor Changes

- [#237](https://github.com/LedgerHQ/wallet-api/pull/237) [`f897a3d`](https://github.com/LedgerHQ/wallet-api/commit/f897a3dd0553a02e3fd8358098de2ac9c6b7d73c) Thanks [@Justkant](https://github.com/Justkant)! - feat: add custom handlers support

### Patch Changes

- Updated dependencies [[`f897a3d`](https://github.com/LedgerHQ/wallet-api/commit/f897a3dd0553a02e3fd8358098de2ac9c6b7d73c)]:
  - @ledgerhq/wallet-api-client@1.2.0
  - @ledgerhq/wallet-api-server@1.3.0
  - @ledgerhq/wallet-api-core@1.3.0

## 1.0.5

### Patch Changes

- Updated dependencies [[`f1b8f8c`](https://github.com/LedgerHQ/wallet-api/commit/f1b8f8c51689885cc0f9b8ff29f38c25392e095e)]:
  - @ledgerhq/wallet-api-client@1.1.0
  - @ledgerhq/wallet-api-core@1.2.0
  - @ledgerhq/wallet-api-server@1.2.0

## 1.0.4

### Patch Changes

- Updated dependencies [[`aa5e239`](https://github.com/LedgerHQ/wallet-api/commit/aa5e2394c934b378b727cf9ab503e61712e26d6d)]:
  - @ledgerhq/wallet-api-core@1.1.0
  - @ledgerhq/wallet-api-client@1.0.3
  - @ledgerhq/wallet-api-server@1.1.2

## 1.0.3

### Patch Changes

- Updated dependencies [[`96dd717`](https://github.com/LedgerHQ/wallet-api/commit/96dd717a9d41cf9d62328c46167af5937b8cf5a4)]:
  - @ledgerhq/wallet-api-server@1.1.1

## 1.0.2

### Patch Changes

- Updated dependencies [[`e0d3933`](https://github.com/LedgerHQ/wallet-api/commit/e0d3933c3df5e1be56d17c61ba0dc316b37e15b5), [`e7afa6e`](https://github.com/LedgerHQ/wallet-api/commit/e7afa6e7ee3e53459e7f27dcd3df8590530ae1c1)]:
  - @ledgerhq/wallet-api-core@1.0.2
  - @ledgerhq/wallet-api-server@1.1.0
  - @ledgerhq/wallet-api-client@1.0.2

## 1.0.1

### Patch Changes

- [#206](https://github.com/LedgerHQ/wallet-api/pull/206) [`a863980`](https://github.com/LedgerHQ/wallet-api/commit/a8639807c69bd31113d820275ffb27d5b3ef6a8e) Thanks [@Justkant](https://github.com/Justkant)! - fix: missing baseUrl for prod tsconfig

- Updated dependencies [[`a863980`](https://github.com/LedgerHQ/wallet-api/commit/a8639807c69bd31113d820275ffb27d5b3ef6a8e)]:
  - @ledgerhq/wallet-api-client@1.0.1
  - @ledgerhq/wallet-api-server@1.0.1
  - @ledgerhq/wallet-api-core@1.0.1

## 1.0.0

### Major Changes

- [#199](https://github.com/LedgerHQ/wallet-api/pull/199) [`9dd2fe3`](https://github.com/LedgerHQ/wallet-api/commit/9dd2fe3bec50c0856fe1ca761fa229bf67e9c386) Thanks [@ComradeAERGO](https://github.com/ComradeAERGO)! - Releasing Wallet API v1.0

### Minor Changes

- [#173](https://github.com/LedgerHQ/wallet-api/pull/173) [`34dad9f`](https://github.com/LedgerHQ/wallet-api/commit/34dad9fa26e0b6cb947cfc2544d63841abdda443) Thanks [@Justkant](https://github.com/Justkant)! - feat: add `device.select` and `device.open`

  Split `device.transport` into `device.select` and `device.open` in order to be able to call multiple times `device.open` without having to select a device again

### Patch Changes

- Updated dependencies [[`9dd2fe3`](https://github.com/LedgerHQ/wallet-api/commit/9dd2fe3bec50c0856fe1ca761fa229bf67e9c386), [`34dad9f`](https://github.com/LedgerHQ/wallet-api/commit/34dad9fa26e0b6cb947cfc2544d63841abdda443)]:
  - @ledgerhq/wallet-api-client@1.0.0
  - @ledgerhq/wallet-api-core@1.0.0
  - @ledgerhq/wallet-api-server@1.0.0

## 0.12.5

### Patch Changes

- Updated dependencies [[`4f69de3`](https://github.com/LedgerHQ/wallet-api/commit/4f69de36f08fbbe5fa7fc5ecfb123d1cf63d7132)]:
  - @ledgerhq/wallet-api-core@0.18.0
  - @ledgerhq/wallet-api-client@0.15.5
  - @ledgerhq/wallet-api-server@0.13.5

## 0.12.4

### Patch Changes

- Updated dependencies [[`524f96b`](https://github.com/LedgerHQ/wallet-api/commit/524f96bb0faba8238be546b96271689ea70b3d16)]:
  - @ledgerhq/wallet-api-client@0.15.4
  - @ledgerhq/wallet-api-core@0.17.1
  - @ledgerhq/wallet-api-server@0.13.4

## 0.12.3

### Patch Changes

- Updated dependencies [[`f01c3ea`](https://github.com/LedgerHQ/wallet-api/commit/f01c3ea098d3053da72b3ca78c17f79410efbcb1), [`7f56de7`](https://github.com/LedgerHQ/wallet-api/commit/7f56de7e147a59a7f383c19067aafcf33e6ca2dc)]:
  - @ledgerhq/wallet-api-client@0.15.3
  - @ledgerhq/wallet-api-core@0.17.0
  - @ledgerhq/wallet-api-server@0.13.3

## 0.12.2

### Patch Changes

- Updated dependencies [[`900319a`](https://github.com/LedgerHQ/wallet-api/commit/900319ada2377c2660f7bf43fdaf6718bbc63602), [`3420226`](https://github.com/LedgerHQ/wallet-api/commit/3420226c6c932f83153893ff2acb5a7bff495faf), [`bb79e38`](https://github.com/LedgerHQ/wallet-api/commit/bb79e3863020f48ae90c12922a06ab429d44a569), [`c7ffb18`](https://github.com/LedgerHQ/wallet-api/commit/c7ffb182a5d895d7c60a9ecfddf1ab0066b20408), [`3b42a93`](https://github.com/LedgerHQ/wallet-api/commit/3b42a935d701a346cc418f078945011109c9e9ae), [`fa9508e`](https://github.com/LedgerHQ/wallet-api/commit/fa9508e23314a0060028f99febf0373d463e0941)]:
  - @ledgerhq/wallet-api-core@0.16.0
  - @ledgerhq/wallet-api-client@0.15.2
  - @ledgerhq/wallet-api-server@0.13.2

## 0.12.1

### Patch Changes

- Updated dependencies [[`10f0321`](https://github.com/LedgerHQ/wallet-api/commit/10f03217bc435c7e9af3de614940c80a65752a1d), [`da89c62`](https://github.com/LedgerHQ/wallet-api/commit/da89c629c2d952fb78b30efbe7fb8bc8deb8b251)]:
  - @ledgerhq/wallet-api-core@0.15.0
  - @ledgerhq/wallet-api-client@0.15.1
  - @ledgerhq/wallet-api-server@0.13.1

## 0.12.0

### Minor Changes

- [#119](https://github.com/LedgerHQ/wallet-api/pull/119) [`331a0af`](https://github.com/LedgerHQ/wallet-api/commit/331a0af27d2aa2af6d8e2d6f5a3ea0c4a0ca43ac) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Backported exchange capabilities from platform API

### Patch Changes

- Updated dependencies [[`331a0af`](https://github.com/LedgerHQ/wallet-api/commit/331a0af27d2aa2af6d8e2d6f5a3ea0c4a0ca43ac)]:
  - @ledgerhq/wallet-api-client@0.15.0
  - @ledgerhq/wallet-api-core@0.14.0
  - @ledgerhq/wallet-api-server@0.13.0

## 0.11.0

### Minor Changes

- [#105](https://github.com/LedgerHQ/wallet-api/pull/105) [`fe39b23`](https://github.com/LedgerHQ/wallet-api/commit/fe39b23f929b0bb3ef58e3255331bdb2369dbb57) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Added wallet-api-tools; simulator now has a version set to 0.0.0

### Patch Changes

- Updated dependencies [[`17560c6`](https://github.com/LedgerHQ/wallet-api/commit/17560c643fac448b3b49f35244472dce97c454e0)]:
  - @ledgerhq/wallet-api-core@0.13.0
  - @ledgerhq/wallet-api-server@0.12.0
  - @ledgerhq/wallet-api-client@0.14.1

## 0.10.2

### Patch Changes

- Updated dependencies [[`b7b4327`](https://github.com/LedgerHQ/wallet-api/commit/b7b432754aa80ab4aefce748f040fe4c9172e90f)]:
  - @ledgerhq/wallet-api-client@0.14.0

## 0.10.1

### Patch Changes

- Updated dependencies [[`8455d18`](https://github.com/LedgerHQ/wallet-api/commit/8455d18bbc8cb9f6e0be08096f88b510b415a82a)]:
  - @ledgerhq/wallet-api-client@0.13.0

## 0.10.0

### Minor Changes

- [#48](https://github.com/LedgerHQ/wallet-api/pull/48) [`c1a5cb2`](https://github.com/LedgerHQ/wallet-api/commit/c1a5cb23f72b7f741d4072e73fd2d3718776e407) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - add storage module

- [#91](https://github.com/LedgerHQ/wallet-api/pull/91) [`cf6537a`](https://github.com/LedgerHQ/wallet-api/commit/cf6537a7c8824eb5732fa94b6785b15644047a3b) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - add wallet module including info and userId methods. Moving capabilities in this new module

### Patch Changes

- Updated dependencies [[`08597c5`](https://github.com/LedgerHQ/wallet-api/commit/08597c5fb17bcf9a03a34632979899684b342ebc), [`c1a5cb2`](https://github.com/LedgerHQ/wallet-api/commit/c1a5cb23f72b7f741d4072e73fd2d3718776e407), [`cf6537a`](https://github.com/LedgerHQ/wallet-api/commit/cf6537a7c8824eb5732fa94b6785b15644047a3b)]:
  - @ledgerhq/wallet-api-server@0.11.0
  - @ledgerhq/wallet-api-client@0.12.0
  - @ledgerhq/wallet-api-core@0.12.0

## 0.9.1

### Patch Changes

- Updated dependencies [[`e80df07`](https://github.com/LedgerHQ/wallet-api/commit/e80df07ea1efe03f815f3fd3b45b93d9bfbf9ed3), [`4eb4024`](https://github.com/LedgerHQ/wallet-api/commit/4eb4024e9c8bde5cbd416778c72a11f5fb041d69)]:
  - @ledgerhq/wallet-api-core@0.11.0
  - @ledgerhq/wallet-api-server@0.10.1
  - @ledgerhq/wallet-api-client@0.11.1

## 0.9.0

### Minor Changes

- [#69](https://github.com/LedgerHQ/wallet-api/pull/69) [`22465a1`](https://github.com/LedgerHQ/wallet-api/commit/22465a17057ba07454485356bd8e0c043432989a) Thanks [@chabroA](https://github.com/chabroA)! - Add bitcoin module with getXPub method

### Patch Changes

- Updated dependencies [[`22465a1`](https://github.com/LedgerHQ/wallet-api/commit/22465a17057ba07454485356bd8e0c043432989a)]:
  - @ledgerhq/wallet-api-client@0.11.0
  - @ledgerhq/wallet-api-core@0.10.0
  - @ledgerhq/wallet-api-server@0.10.0

## 0.8.2

### Patch Changes

- [`0ada3a0`](https://github.com/LedgerHQ/wallet-api/commit/0ada3a0e0480ba8baffbe9fb9f7a2a1268640969) Thanks [@Justkant](https://github.com/Justkant)! - chore: bump version

- Updated dependencies [[`0ada3a0`](https://github.com/LedgerHQ/wallet-api/commit/0ada3a0e0480ba8baffbe9fb9f7a2a1268640969), [`ec07069`](https://github.com/LedgerHQ/wallet-api/commit/ec07069b2a5c0ed455df17aaac5e9690a73896c3)]:
  - @ledgerhq/wallet-api-server@0.9.2
  - @ledgerhq/wallet-api-core@0.9.2
  - @ledgerhq/wallet-api-client@0.10.2

## 0.8.1

### Patch Changes

- Updated dependencies [[`10a732e`](https://github.com/LedgerHQ/wallet-api/commit/10a732e5986e482077b28679b7a68c078e9c4884)]:
  - @ledgerhq/wallet-api-core@0.9.1
  - @ledgerhq/wallet-api-client@0.10.1
  - @ledgerhq/wallet-api-server@0.9.1

## 0.8.0

### Minor Changes

- [#70](https://github.com/LedgerHQ/wallet-api/pull/70) [`4c75e55`](https://github.com/LedgerHQ/wallet-api/commit/4c75e55da8bffd1a76e97bb3f3eb48dab56223f8) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Refactored error strategy to have two levels of error protocol

### Patch Changes

- Updated dependencies [[`4c75e55`](https://github.com/LedgerHQ/wallet-api/commit/4c75e55da8bffd1a76e97bb3f3eb48dab56223f8)]:
  - @ledgerhq/wallet-api-client@0.10.0
  - @ledgerhq/wallet-api-core@0.9.0
  - @ledgerhq/wallet-api-server@0.9.0

## 0.7.3

### Patch Changes

- Updated dependencies [[`e99591b`](https://github.com/LedgerHQ/wallet-api/commit/e99591bbaa260a3d7e39d60739add18c0cb64134)]:
  - @ledgerhq/wallet-api-client@0.9.0

## 0.7.2

### Patch Changes

- [`3994b91`](https://github.com/LedgerHQ/wallet-api/commit/3994b9155f57a1ac3e762be0db67d06f6016cff8) Thanks [@Justkant](https://github.com/Justkant)! - fix: export the new device profile

## 0.7.1

### Patch Changes

- [`a9af533`](https://github.com/LedgerHQ/wallet-api/commit/a9af533917ef6da10c74783a9c04356eb3d93ddc) Thanks [@Justkant](https://github.com/Justkant)! - fix: use transportId instead deviceId

## 0.7.0

### Minor Changes

- [#50](https://github.com/LedgerHQ/wallet-api/pull/50) [`21869d1`](https://github.com/LedgerHQ/wallet-api/commit/21869d121e5542b24a04ac2b659b34449555817a) Thanks [@Justkant](https://github.com/Justkant)! - feat(simulator): added device profile

## 0.6.4

### Patch Changes

- Updated dependencies [[`acab9b3`](https://github.com/LedgerHQ/wallet-api/commit/acab9b31d1463fc792d4f467308b9036c82fff28)]:
  - @ledgerhq/wallet-api-server@0.8.1

## 0.6.3

### Patch Changes

- Updated dependencies [[`fcb24f5`](https://github.com/LedgerHQ/wallet-api/commit/fcb24f541ad04698185ad7a58280513d42d2669f), [`0dd40b3`](https://github.com/LedgerHQ/wallet-api/commit/0dd40b31c74fe2fa5f87d2df47944aa5fe652a9a)]:
  - @ledgerhq/wallet-api-client@0.8.0
  - @ledgerhq/wallet-api-core@0.8.0
  - @ledgerhq/wallet-api-server@0.8.0

## 0.6.2

### Patch Changes

- Updated dependencies [[`f9ad9a9`](https://github.com/LedgerHQ/wallet-api/commit/f9ad9a9d03b9e638897c63a29229d29f1c073f08), [`b63f820`](https://github.com/LedgerHQ/wallet-api/commit/b63f820722caf18a236105bdc2e80ec4f73935a3)]:
  - @ledgerhq/wallet-api-client@0.7.1
  - @ledgerhq/wallet-api-server@0.7.1

## 0.6.1

### Patch Changes

- Updated dependencies [[`4572761`](https://github.com/LedgerHQ/wallet-api/commit/45727617dd415589f39fe7fcd6474a4ec681b0ce)]:
  - @ledgerhq/wallet-api-client@0.7.0
  - @ledgerhq/wallet-api-core@0.7.0
  - @ledgerhq/wallet-api-server@0.7.0

## 0.6.0

### Minor Changes

- [#37](https://github.com/LedgerHQ/wallet-api/pull/37) [`016d399`](https://github.com/LedgerHQ/wallet-api/commit/016d399d9e1daa98eae30dc1050c4c5bf44980c6) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - fixed errors; added permissions

### Patch Changes

- Updated dependencies [[`016d399`](https://github.com/LedgerHQ/wallet-api/commit/016d399d9e1daa98eae30dc1050c4c5bf44980c6)]:
  - @ledgerhq/wallet-api-client@0.6.0
  - @ledgerhq/wallet-api-core@0.6.0
  - @ledgerhq/wallet-api-server@0.6.0

## 0.5.4

### Patch Changes

- Updated dependencies [[`c0913d5`](https://github.com/LedgerHQ/wallet-api/commit/c0913d517f2aab12e3a4054329b26ef4cdedd4f6)]:
  - @ledgerhq/wallet-api-core@0.5.3
  - @ledgerhq/wallet-api-client@0.5.3
  - @ledgerhq/wallet-api-server@0.5.4

## 0.5.3

### Patch Changes

- Updated dependencies [[`da17a69`](https://github.com/LedgerHQ/wallet-api/commit/da17a691fc8534190c5839b5b38a9cdae8591914)]:
  - @ledgerhq/wallet-api-core@0.5.2
  - @ledgerhq/wallet-api-client@0.5.2
  - @ledgerhq/wallet-api-server@0.5.3

## 0.5.2

### Patch Changes

- Updated dependencies [[`c26f86a`](https://github.com/LedgerHQ/wallet-api/commit/c26f86abdd5685fd8a7f06a135633b2bd9ea5765)]:
  - @ledgerhq/wallet-api-core@0.5.1
  - @ledgerhq/wallet-api-client@0.5.1
  - @ledgerhq/wallet-api-server@0.5.2

## 0.5.1

### Patch Changes

- Updated dependencies [[`1fcf7bc`](https://github.com/LedgerHQ/wallet-api/commit/1fcf7bc963a77498b2073a9b31ce913517be5126)]:
  - @ledgerhq/wallet-api-server@0.5.1

## 0.5.0

### Minor Changes

- [`4a91ced`](https://github.com/LedgerHQ/wallet-api/commit/4a91cede76d82d14c6c4f15fa112e5e20244d9bb) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Reworked type system

### Patch Changes

- Updated dependencies [[`4a91ced`](https://github.com/LedgerHQ/wallet-api/commit/4a91cede76d82d14c6c4f15fa112e5e20244d9bb)]:
  - @ledgerhq/wallet-api-client@0.5.0
  - @ledgerhq/wallet-api-core@0.5.0
  - @ledgerhq/wallet-api-server@0.5.0

## 0.4.0

### Minor Changes

- [`6382409`](https://github.com/LedgerHQ/wallet-api/commit/6382409a7a8eae0a2eb759da418f6666ed890f2c) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Added WalletAPIClient handlers

### Patch Changes

- Updated dependencies [[`6382409`](https://github.com/LedgerHQ/wallet-api/commit/6382409a7a8eae0a2eb759da418f6666ed890f2c)]:
  - @ledgerhq/wallet-api-client@0.4.0
  - @ledgerhq/wallet-api-core@0.4.0
  - @ledgerhq/wallet-api-server@0.4.0

## 0.3.0

### Minor Changes

- [#27](https://github.com/LedgerHQ/wallet-api/pull/27) [`933e0e2`](https://github.com/LedgerHQ/wallet-api/commit/933e0e29853a22328bc9e193f0de968a05d4593e) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Reintroduced WalletAPIClient

### Patch Changes

- Updated dependencies [[`933e0e2`](https://github.com/LedgerHQ/wallet-api/commit/933e0e29853a22328bc9e193f0de968a05d4593e)]:
  - @ledgerhq/wallet-api-client@0.3.0
  - @ledgerhq/wallet-api-core@0.3.0
  - @ledgerhq/wallet-api-server@0.3.0

## 0.2.0

### Minor Changes

- [#23](https://github.com/LedgerHQ/wallet-api/pull/23) [`3125934`](https://github.com/LedgerHQ/wallet-api/commit/3125934f3137f292231c59df1d1fa7d220a10eb7) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Implemented most of the wallet-api-server.

### Patch Changes

- Updated dependencies [[`3125934`](https://github.com/LedgerHQ/wallet-api/commit/3125934f3137f292231c59df1d1fa7d220a10eb7)]:
  - @ledgerhq/wallet-api-core@0.2.0
  - @ledgerhq/wallet-api-server@0.2.0
