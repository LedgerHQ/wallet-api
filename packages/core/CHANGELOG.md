# @ledgerhq/wallet-api-core

## 2.6.0

### Minor Changes

- [#667](https://github.com/LedgerHQ/wallet-api/pull/667) [`e77e422`](https://github.com/LedgerHQ/wallet-api/commit/e77e4224b58038220b2f0f9ba25ffa906c266a69) Thanks [@Justkant](https://github.com/Justkant)! - Accept an optional `options.path` on `message.sign`: the full derivation path of the address to sign with, for example `m/84'/0'/0'/0/5`. It lets a dapp ask for a signature from an address of the account other than the current receive address, using a path it got from `bitcoin.getAddresses`. Wallets must reject a path that does not belong to `accountId`. On single-address accounts such as EVM, only the account's own path is valid. Requests without `path` are unchanged. A host must upgrade core and server together: a server built against an older core strips `path` silently.

## 2.5.0

### Minor Changes

- [#663](https://github.com/LedgerHQ/wallet-api/pull/663) [`49583b5`](https://github.com/LedgerHQ/wallet-api/commit/49583b58a7c65ffee5e264696d75e5b2d0397ef2) Thanks [@henri-ly](https://github.com/henri-ly)! - Accept an optional `meta` on `bitcoin.signPsbt`, as on `transaction.signRaw`. The server forwards it to the wallet handler, and the client takes it as a trailing parameter after `options`. A live app can then tag a PSBT request, e.g. with the `requestGroupId` that `custom.signature.cancel` uses. Requests without `meta` are unchanged. A host must upgrade core and server together: a server built against an older core strips `meta` silently.

## 2.4.0

### Minor Changes

- [#655](https://github.com/LedgerHQ/wallet-api/pull/655) [`719bde1`](https://github.com/LedgerHQ/wallet-api/commit/719bde166e6ed44ea7f9a1aede58da09b4a4760a) Thanks [@cted-ledger](https://github.com/cted-ledger)! - Add an optional `balances` breakdown (`value`, `locked`, `pool`, `private`) to the account, and optional `pools` and `private` filters to `account.getMaxSpendable`. The client takes the filters as a trailing `options` parameter. Accounts and requests without them are unchanged. A host must upgrade core and server together: a server built against an older core strips the filters silently and answers the unfiltered max.

## 2.3.0

### Minor Changes

- [#636](https://github.com/LedgerHQ/wallet-api/pull/636) [`a1ada16`](https://github.com/LedgerHQ/wallet-api/commit/a1ada1654f1c4c4603f1bf80159df69a365c7626) Thanks [@liviuciulinaru](https://github.com/liviuciulinaru)! - Add an optional `categories: string[]` to `Currency` (for example `["stocks"]` or `["stablecoins"]`), on crypto and token currencies. `currency.list` keeps the field when the wallet sends it. An empty array means that the wallet knows no category for this currency. The field is absent when the wallet has no category data for this currency, for example on a `CryptoCurrency` in Ledger Wallet. The client changes an invalid value to `undefined`, so one bad currency does not fail `currency.list`. A live app must use a client built against this core version, because an older client removes `categories` when it parses the result.

## 2.2.0

### Minor Changes

- [#622](https://github.com/LedgerHQ/wallet-api/pull/622) [`7f3b7e4`](https://github.com/LedgerHQ/wallet-api/commit/7f3b7e484844dcdcf12842dbf1e1454918d1ed9e) Thanks [@vladyslavchupovskiy-ext-art](https://github.com/vladyslavchupovskiy-ext-art)! - Accept an optional `options` (`hwAppId`, `dependencies`) on `bitcoin.signPsbt`, with the same shape as `transaction.signRaw`. The server forwards it to the wallet handler, and the client takes it as a trailing parameter. `hwAppId` names the device app that signs; which apps are accepted is up to the wallet. Requests without `options` are unchanged. A host must upgrade core and server together: a server built against an older core strips `options` silently.

## 2.1.0

### Minor Changes

- [#612](https://github.com/LedgerHQ/wallet-api/pull/612) [`635d378`](https://github.com/LedgerHQ/wallet-api/commit/635d37883a26a82eb09743a1aa9f26975d8cd21e) Thanks [@CremaFR](https://github.com/CremaFR)! - Add `account.getMaxSpendable({ accountId }) -> { maxSpendable }`. The wallet returns the single-transaction send-max heuristic for one account (atomic amount as a string). Hosts that do not implement the method reject with "not implemented".

## 2.0.0

### Major Changes

- [#598](https://github.com/LedgerHQ/wallet-api/pull/598) [`916d7a3`](https://github.com/LedgerHQ/wallet-api/commit/916d7a398ef0dc656e7c5af06524639b20f73b32) Thanks [@gre-ledger](https://github.com/gre-ledger)! - chore: remove @ledgerhq/errors dependency

### Minor Changes

- [#603](https://github.com/LedgerHQ/wallet-api/pull/603) [`627126a`](https://github.com/LedgerHQ/wallet-api/commit/627126a514af9d114d8f0e9cdec87bc00dfdb9e4) Thanks [@CremaFR](https://github.com/CremaFR)! - Add HyperCore to the Wallet API family registry so hosts can expose its currency metadata.

## 1.35.0

### Minor Changes

- [#596](https://github.com/LedgerHQ/wallet-api/pull/596) [`ebf82d2`](https://github.com/LedgerHQ/wallet-api/commit/ebf82d221270668faead89c5d7981f69f4dfbf88) Thanks [@mdomanski-ext-ledger](https://github.com/mdomanski-ext-ledger)! - feat: add Aleo support

## 1.34.0

### Minor Changes

- [#589](https://github.com/LedgerHQ/wallet-api/pull/589) [`b567a77`](https://github.com/LedgerHQ/wallet-api/commit/b567a772b43c08e54bb5ed63b125256119888dbd) Thanks [@Justkant](https://github.com/Justkant)! - Add an optional `readiness` field to the `Account` type to let live-apps know whether an account is ready for outgoing operations (send, swap, etc.).

  The field is a structured object `{ ready: boolean; reason?: string }` and stays chain-agnostic, covering activation concepts such as Tezos key revelation and Sei address association. A documented starter set of `reason` values is exported as `AccountReadinessReason` (e.g. `"activationRequired"`). When `readiness` is omitted, the account is assumed ready.

## 1.33.0

### Minor Changes

- [#587](https://github.com/LedgerHQ/wallet-api/pull/587) [`020cc67`](https://github.com/LedgerHQ/wallet-api/commit/020cc67e5cdc02e89cf98b1a72945da5e6ec72a5) Thanks [@lysyi3m](https://github.com/lysyi3m)! - Add `account.getPublicKey({ accountId, derivationPath? }) -> { publicKey }`. The wallet resolves the key per family in its native encoding (e.g. base58 for Tezos); unsupported families reject with "not implemented".

  Deprecate `Account.publicKey` in favor of this method; the field is not populated by the wallet.

## 1.32.1

### Patch Changes

- [#585](https://github.com/LedgerHQ/wallet-api/pull/585) [`89a29dd`](https://github.com/LedgerHQ/wallet-api/commit/89a29ddf6556ca466d91429995d402f7a11cd381) Thanks [@YazhuEth](https://github.com/YazhuEth)! - test: exercise the ledger-live bump automation

## 1.32.0

### Minor Changes

- [#582](https://github.com/LedgerHQ/wallet-api/pull/582) [`98a87b4`](https://github.com/LedgerHQ/wallet-api/commit/98a87b41094be8951425edab4ff05dcaaf942554) Thanks [@lysyi3m](https://github.com/lysyi3m)! - Add an optional `publicKey` field to `Account` (type, schema, serializer), exposing an account's public key for account-based families that have one. Enables dApp flows that need the public key up front.

## 1.31.1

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

## 1.31.0

### Minor Changes

- [#537](https://github.com/LedgerHQ/wallet-api/pull/537) [`ac74ddb`](https://github.com/LedgerHQ/wallet-api/commit/ac74ddb4e8d2028db016a27642ea0a6233d80a06) Thanks [@Justkant](https://github.com/Justkant)! - Add optional `allowManager` support to `device.transport` and `device.select` request params so hosts can handle manager permission during device connection.

## 1.30.1

### Patch Changes

- [#534](https://github.com/LedgerHQ/wallet-api/pull/534) [`7675a8f`](https://github.com/LedgerHQ/wallet-api/commit/7675a8fd9717016c04dd5eb1804a9590fa65252f) Thanks [@francois-guerin-ledger](https://github.com/francois-guerin-ledger)! - chore: align Tron types with Ledger Wallet

## 1.30.0

### Minor Changes

- [#520](https://github.com/LedgerHQ/wallet-api/pull/520) [`d2ac4a3`](https://github.com/LedgerHQ/wallet-api/commit/d2ac4a339c308001fbbb13d3b2fcde7262be4c6c) Thanks [@CremaFR](https://github.com/CremaFR)! - Add uiUseCase optional parameter to account.request

## 1.29.0

### Minor Changes

- [#516](https://github.com/LedgerHQ/wallet-api/pull/516) [`8b46ecf`](https://github.com/LedgerHQ/wallet-api/commit/8b46ecfb45f3c891c2704683a07653f5c3d0a686) Thanks [@hhumphrey-ledger](https://github.com/hhumphrey-ledger)! - Remove unauthorize store guard, logic moving to LW

## 1.28.0

### Minor Changes

- [#515](https://github.com/LedgerHQ/wallet-api/pull/515) [`d5ad3af`](https://github.com/LedgerHQ/wallet-api/commit/d5ad3af905b5661a579235493f9059f91117dc11) Thanks [@Justkant](https://github.com/Justkant)! - feat(bitcoin): add `getAddresses` across wallet-api stack

  Introduce `bitcoin.getAddresses` end-to-end in core/client/server/simulator and tooling (types, handlers, permissions, command selector, and docs). Also fix server intention filtering so mixed requests keep supported `"payment"` intentions instead of dropping all results, with simulator tests covering unsupported and mixed intention cases.

## 1.27.0

### Minor Changes

- [#492](https://github.com/LedgerHQ/wallet-api/pull/492) [`9ceb848`](https://github.com/LedgerHQ/wallet-api/commit/9ceb84854c481e35a9120ef81eeee70f01096dbf) Thanks [@qperrot](https://github.com/qperrot)! - Support changeAddress on bitcoin

## 1.26.1

### Patch Changes

- [#490](https://github.com/LedgerHQ/wallet-api/pull/490) [`59e6b33`](https://github.com/LedgerHQ/wallet-api/commit/59e6b33c106d965603b2e414aec9ebb387146414) Thanks [@Justkant](https://github.com/Justkant)! - chore: update some dependencies

## 1.26.0

### Minor Changes

- [#486](https://github.com/LedgerHQ/wallet-api/pull/486) [`142e031`](https://github.com/LedgerHQ/wallet-api/commit/142e0318bff2a313dee30ac8a6fa6d1d50f37dbf) Thanks [@Justkant](https://github.com/Justkant)! - refactor(vechain): remove thor-devkit dependency, inline transaction types, update validation schema (add comment/abi, maxFeePerGas, make gasPriceCoef optional)

## 1.25.0

### Minor Changes

- [#484](https://github.com/LedgerHQ/wallet-api/pull/484) [`f6f5cd3`](https://github.com/LedgerHQ/wallet-api/commit/f6f5cd39730bcfd7ef2f89b98eb543342a509621) Thanks [@Justkant](https://github.com/Justkant)! - feat(ton): add named payload types and raw schemas for pool & vesting operations

## 1.24.2

### Patch Changes

- [#482](https://github.com/LedgerHQ/wallet-api/pull/482) [`38988e6`](https://github.com/LedgerHQ/wallet-api/commit/38988e60159a7b374175e6c73b197c314c2701e5) Thanks [@philipptpunkt](https://github.com/philipptpunkt)! - add sponsored param to serializer for ethereum transactions

## 1.24.1

### Patch Changes

- [#479](https://github.com/LedgerHQ/wallet-api/pull/479) [`9200102`](https://github.com/LedgerHQ/wallet-api/commit/9200102857a09d9d6c8dd32bcfce8a567c1c79bd) Thanks [@philipptpunkt](https://github.com/philipptpunkt)! - add sponsored parameter for ethereum transaction type

## 1.24.0

### Minor Changes

- [#475](https://github.com/LedgerHQ/wallet-api/pull/475) [`95eb6be`](https://github.com/LedgerHQ/wallet-api/commit/95eb6be76bf3adadab49248760943d5836ecb78d) Thanks [@Justkant](https://github.com/Justkant)! - feat: add transaction.signRaw method and related schema for raw transaction signing

- [#474](https://github.com/LedgerHQ/wallet-api/pull/474) [`8db2ee4`](https://github.com/LedgerHQ/wallet-api/commit/8db2ee4a720541996533bf0d9165cf4cba292a49) Thanks [@semeano](https://github.com/semeano)! - Add Kaspa support

## 1.23.0

### Minor Changes

- [#469](https://github.com/LedgerHQ/wallet-api/pull/469) [`788b32d`](https://github.com/LedgerHQ/wallet-api/commit/788b32d766a83edc7f399beeb8afe587fe5b0c5c) Thanks [@Canestin](https://github.com/Canestin)! - feat: bitcoin support psbt signing

## 1.22.0

### Minor Changes

- [#467](https://github.com/LedgerHQ/wallet-api/pull/467) [`953988e`](https://github.com/LedgerHQ/wallet-api/commit/953988e15cf7ad36565c4f4254528a8b1c2f1c21) Thanks [@cgrellard-ledger](https://github.com/cgrellard-ledger)! - Add a useCase parameter to account.request and a areCurrenciesFiltered property to account.request wallet handler

## 1.21.1

### Patch Changes

- [#463](https://github.com/LedgerHQ/wallet-api/pull/463) [`1256bea`](https://github.com/LedgerHQ/wallet-api/commit/1256bea58a00babd06c510d20f7b14aa6e35c891) Thanks [@ofreyssinet-ledger](https://github.com/ofreyssinet-ledger)! - Add "apex" to device type

## 1.21.0

### Minor Changes

- [#459](https://github.com/LedgerHQ/wallet-api/pull/459) [`8357fe5`](https://github.com/LedgerHQ/wallet-api/commit/8357fe5a98e4f97d9f2af81abecb58990468a01a) Thanks [@LucasWerey](https://github.com/LucasWerey)! - Add drawerConfiguration to be able to customize MAD

## 1.20.0

### Minor Changes

- [#451](https://github.com/LedgerHQ/wallet-api/pull/451) [`ebc8996`](https://github.com/LedgerHQ/wallet-api/commit/ebc8996e4646fa52410e68c19791c9f8e8b4f4bf) Thanks [@Justkant](https://github.com/Justkant)! - feat: add sign message options

## 1.19.1

### Patch Changes

- [#449](https://github.com/LedgerHQ/wallet-api/pull/449) [`3d5a3ec`](https://github.com/LedgerHQ/wallet-api/commit/3d5a3ec46499ae93c94d7c3a423ece402741d002) Thanks [@Justkant](https://github.com/Justkant)! - fix: missing exhaustive check on ton payload serializer

## 1.19.0

### Minor Changes

- [#447](https://github.com/LedgerHQ/wallet-api/pull/447) [`8206dac`](https://github.com/LedgerHQ/wallet-api/commit/8206dac5ec44a7cc259fdebdc04248364915b68f) Thanks [@Justkant](https://github.com/Justkant)! - feat(ton): expose ton payload for all possible actions

## 1.18.0

### Minor Changes

- [#444](https://github.com/LedgerHQ/wallet-api/pull/444) [`38a17e0`](https://github.com/LedgerHQ/wallet-api/commit/38a17e07e1ecfb33c04a732842b415694e7475a9) Thanks [@Moustafa-Koterba](https://github.com/Moustafa-Koterba)! - Support RAW tx for Solana

## 1.17.1

### Patch Changes

- [#443](https://github.com/LedgerHQ/wallet-api/pull/443) [`435319e`](https://github.com/LedgerHQ/wallet-api/commit/435319e3502f774aa26431da1d1304e48276841e) Thanks [@qperrot](https://github.com/qperrot)! - Add approve and revoke type

## 1.17.0

### Minor Changes

- [#440](https://github.com/LedgerHQ/wallet-api/pull/440) [`0366a27`](https://github.com/LedgerHQ/wallet-api/commit/0366a27fcc47d1eddd2b840904900a8437abed3f) Thanks [@jonezque](https://github.com/jonezque)! - support sui family

## 1.16.0

### Minor Changes

- [#436](https://github.com/LedgerHQ/wallet-api/pull/436) [`74647a4`](https://github.com/LedgerHQ/wallet-api/commit/74647a4fc01f7a50c0ed18ad4e341bb56c1c12aa) Thanks [@CremaFR](https://github.com/CremaFR)! - feat: new param to customize account request

## 1.15.0

### Minor Changes

- [#430](https://github.com/LedgerHQ/wallet-api/pull/430) [`4ed8d9a`](https://github.com/LedgerHQ/wallet-api/commit/4ed8d9a8b0747593374dd90a762e924494151c0e) Thanks [@semeano](https://github.com/semeano)! - Add support for Aptos

## 1.14.0

### Minor Changes

- [#428](https://github.com/LedgerHQ/wallet-api/pull/428) [`9724dce`](https://github.com/LedgerHQ/wallet-api/commit/9724dcea7c73da3cdf71e3b994f1d08d6078adf3) Thanks [@jccguimaraes](https://github.com/jccguimaraes)! - add support for coin aptos

## 1.13.0

### Minor Changes

- [#393](https://github.com/LedgerHQ/wallet-api/pull/393) [`9261475`](https://github.com/LedgerHQ/wallet-api/commit/926147536eb309f2c19c90e9f7217e599fde2bf6) Thanks [@Justkant](https://github.com/Justkant)! - feat: add bitcoin.getAddress and bitcoin.getPublicKey

## 1.12.0

### Minor Changes

- [#389](https://github.com/LedgerHQ/wallet-api/pull/389) [`d7910f0`](https://github.com/LedgerHQ/wallet-api/commit/d7910f0c0ca983862610ee6982cd7a98f260d6a7) Thanks [@sprohaszka-ledger](https://github.com/sprohaszka-ledger)! - Add TON support

## 1.11.0

### Minor Changes

- [#379](https://github.com/LedgerHQ/wallet-api/pull/379) [`46007fc`](https://github.com/LedgerHQ/wallet-api/commit/46007fc924eb0497344a5f3c5f0eb751e1ef5322) Thanks [@Justkant](https://github.com/Justkant)! - feat: add optional dependencies option on transaction sign and broadcast

## 1.10.1

### Patch Changes

- [#346](https://github.com/LedgerHQ/wallet-api/pull/346) [`a738747`](https://github.com/LedgerHQ/wallet-api/commit/a7387476e6fc071927152417ad16f6fdd1433f35) Thanks [@Justkant](https://github.com/Justkant)! - fix: loosen family validation to provide better forward compatibility

- [#349](https://github.com/LedgerHQ/wallet-api/pull/349) [`11a705f`](https://github.com/LedgerHQ/wallet-api/commit/11a705fa42ecf0f17234bbf536a7e7b8254aeed9) Thanks [@Justkant](https://github.com/Justkant)! - fix: serializeError handling and allow passthrough for unknown errors

## 1.10.0

### Minor Changes

- [#344](https://github.com/LedgerHQ/wallet-api/pull/344) [`2f325fe`](https://github.com/LedgerHQ/wallet-api/commit/2f325fe0b4e13b209af9eced302c383483d8eee3) Thanks [@Wozacosta](https://github.com/Wozacosta)! - feat: add casper family

- [#343](https://github.com/LedgerHQ/wallet-api/pull/343) [`a2af615`](https://github.com/LedgerHQ/wallet-api/commit/a2af615eb368cd17511a37f296a5c8e1910a144e) Thanks [@Wozacosta](https://github.com/Wozacosta)! - feat: add internet_computer family

### Patch Changes

- [#334](https://github.com/LedgerHQ/wallet-api/pull/334) [`091cf53`](https://github.com/LedgerHQ/wallet-api/commit/091cf534f5637f37789877bcdba34a2dec7d6c5d) Thanks [@Wozacosta](https://github.com/Wozacosta)! - update manifest json schema

## 1.9.0

### Minor Changes

- [#335](https://github.com/LedgerHQ/wallet-api/pull/335) [`0719773`](https://github.com/LedgerHQ/wallet-api/commit/0719773948ef4e754fdcee179f094539a3edc31b) Thanks [@Wozacosta](https://github.com/Wozacosta)! - feat: add stacks family

## 1.8.0

### Minor Changes

- [#332](https://github.com/LedgerHQ/wallet-api/pull/332) [`1f5bd03`](https://github.com/LedgerHQ/wallet-api/commit/1f5bd03406bd0648685e46753089f32af7837269) Thanks [@Justkant](https://github.com/Justkant)! - feat: add vechain family

## 1.7.2

### Patch Changes

- [#310](https://github.com/LedgerHQ/wallet-api/pull/310) [`e1c2efa`](https://github.com/LedgerHQ/wallet-api/commit/e1c2efaa103d05b57d06c40897490cbf21394c57) Thanks [@ofreyssinet-ledger](https://github.com/ofreyssinet-ledger)! - add "europa" to DeviceType

## 1.7.1

### Patch Changes

- [#302](https://github.com/LedgerHQ/wallet-api/pull/302) [`181edfd`](https://github.com/LedgerHQ/wallet-api/commit/181edfd78d43bba156919afedd2b12b4e3e24290) Thanks [@Wozacosta](https://github.com/Wozacosta)! - handle parentAccount when requesting an account

## 1.7.0

### Minor Changes

- [#288](https://github.com/LedgerHQ/wallet-api/pull/288) [`5fabdc6`](https://github.com/LedgerHQ/wallet-api/commit/5fabdc62fb10fae8e55b2a3f5a802feff9bd5911) Thanks [@Philippoes](https://github.com/Philippoes)! - add support for tron 2.0 staking

## 1.6.2

### Patch Changes

- [#289](https://github.com/LedgerHQ/wallet-api/pull/289) [`6f98647`](https://github.com/LedgerHQ/wallet-api/commit/6f986478bb04901fa5eb3828a2f3b9c0953d2b1a) Thanks [@Wozacosta](https://github.com/Wozacosta)! - Allows tokenCurrency field for handlers also accepting an account id

## 1.6.1

### Patch Changes

- [#290](https://github.com/LedgerHQ/wallet-api/pull/290) [`d183e61`](https://github.com/LedgerHQ/wallet-api/commit/d183e61bd70b72a56d8fe293fcaaac0cd918bbbd) Thanks [@Justkant](https://github.com/Justkant)! - chore: scope all packages

## 1.6.0

### Minor Changes

- [#277](https://github.com/LedgerHQ/wallet-api/pull/277) [`51b9152`](https://github.com/LedgerHQ/wallet-api/commit/51b91524dd1f7142810009b88384aca299372122) Thanks [@sprohaszka-ledger](https://github.com/sprohaszka-ledger)! - add start exchange ng

- [#278](https://github.com/LedgerHQ/wallet-api/pull/278) [`e7e609e`](https://github.com/LedgerHQ/wallet-api/commit/e7e609e23203357b1d31927c860e33a37bcae9a8) Thanks [@ComradeAERGO](https://github.com/ComradeAERGO)! - Adding type support for custom events

## 1.5.0

### Minor Changes

- [#274](https://github.com/LedgerHQ/wallet-api/pull/274) [`a466649`](https://github.com/LedgerHQ/wallet-api/commit/a4666492fe8312f8fdfca135e30afc5d34cae865) Thanks [@Justkant](https://github.com/Justkant)! - feat: improve custom handler types

- [#271](https://github.com/LedgerHQ/wallet-api/pull/271) [`6a5771c`](https://github.com/LedgerHQ/wallet-api/commit/6a5771c0ec0349f68f8be1c07d6adfce2a418a25) Thanks [@jdomingos](https://github.com/jdomingos)! - add optional attributes for PolkadotTransaction

### Patch Changes

- [#270](https://github.com/LedgerHQ/wallet-api/pull/270) [`0bd66f5`](https://github.com/LedgerHQ/wallet-api/commit/0bd66f57e23e0f5704e2b780bd8e6eae7b1eba25) Thanks [@Wozacosta](https://github.com/Wozacosta)! - allow empty (void) values to be returned by the RPCNode requests

- [#273](https://github.com/LedgerHQ/wallet-api/pull/273) [`0eda7fa`](https://github.com/LedgerHQ/wallet-api/commit/0eda7fa899e9405eec46fa55cf8ea986d1b14484) Thanks [@Justkant](https://github.com/Justkant)! - fix: WindowMessageTransport accepts same origin messages

  In order to support browserViews in electron

## 1.4.0

### Minor Changes

- [#266](https://github.com/LedgerHQ/wallet-api/pull/266) [`746a6ab`](https://github.com/LedgerHQ/wallet-api/commit/746a6ab9e2e826625d41d5df3d516ffe30b3941d) Thanks [@Justkant](https://github.com/Justkant)! - feat(exchange): add optional tokenCurrency

## 1.3.1

### Patch Changes

- [#261](https://github.com/LedgerHQ/wallet-api/pull/261) [`2cb974c`](https://github.com/LedgerHQ/wallet-api/commit/2cb974c0e6ed4ed3c6a707cbf27b6a8ff12c5ca1) Thanks [@RamyEB](https://github.com/RamyEB)! - Enable blockHeight to be undefined

## 1.3.0

### Minor Changes

- [#237](https://github.com/LedgerHQ/wallet-api/pull/237) [`f897a3d`](https://github.com/LedgerHQ/wallet-api/commit/f897a3dd0553a02e3fd8358098de2ac9c6b7d73c) Thanks [@Justkant](https://github.com/Justkant)! - feat: add custom handlers support

## 1.2.0

### Minor Changes

- [`f1b8f8c`](https://github.com/LedgerHQ/wallet-api/commit/f1b8f8c51689885cc0f9b8ff29f38c25392e095e) Thanks [@Justkant](https://github.com/Justkant)! - feat: add params to save swap history (#228)

## 1.1.0

### Minor Changes

- [#220](https://github.com/LedgerHQ/wallet-api/pull/220) [`aa5e239`](https://github.com/LedgerHQ/wallet-api/commit/aa5e2394c934b378b727cf9ab503e61712e26d6d) Thanks [@Philippoes](https://github.com/Philippoes)! - Add optional validator properties to CosmosTransaction

## 1.0.2

### Patch Changes

- [#212](https://github.com/LedgerHQ/wallet-api/pull/212) [`e0d3933`](https://github.com/LedgerHQ/wallet-api/commit/e0d3933c3df5e1be56d17c61ba0dc316b37e15b5) Thanks [@sarneijim](https://github.com/sarneijim)! - Add custom fee to swap

## 1.0.1

### Patch Changes

- [#206](https://github.com/LedgerHQ/wallet-api/pull/206) [`a863980`](https://github.com/LedgerHQ/wallet-api/commit/a8639807c69bd31113d820275ffb27d5b3ef6a8e) Thanks [@Justkant](https://github.com/Justkant)! - fix: missing baseUrl for prod tsconfig

## 1.0.0

### Major Changes

- [#199](https://github.com/LedgerHQ/wallet-api/pull/199) [`9dd2fe3`](https://github.com/LedgerHQ/wallet-api/commit/9dd2fe3bec50c0856fe1ca761fa229bf67e9c386) Thanks [@ComradeAERGO](https://github.com/ComradeAERGO)! - Releasing Wallet API v1.0

### Minor Changes

- [#173](https://github.com/LedgerHQ/wallet-api/pull/173) [`34dad9f`](https://github.com/LedgerHQ/wallet-api/commit/34dad9fa26e0b6cb947cfc2544d63841abdda443) Thanks [@Justkant](https://github.com/Justkant)! - feat: add `device.select` and `device.open`

  Split `device.transport` into `device.select` and `device.open` in order to be able to call multiple times `device.open` without having to select a device again

## 0.18.0

### Minor Changes

- [#164](https://github.com/LedgerHQ/wallet-api/pull/164) [`4f69de3`](https://github.com/LedgerHQ/wallet-api/commit/4f69de36f08fbbe5fa7fc5ecfb123d1cf63d7132) Thanks [@bill0x2A](https://github.com/bill0x2A)! - Adds an enum with the valid values for a StellarTransaction memoType - replacing the current string type

## 0.17.1

### Patch Changes

- [#159](https://github.com/LedgerHQ/wallet-api/pull/159) [`524f96b`](https://github.com/LedgerHQ/wallet-api/commit/524f96bb0faba8238be546b96271689ea70b3d16) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Added optional meta object to all sign operations

## 0.17.0

### Minor Changes

- [#157](https://github.com/LedgerHQ/wallet-api/pull/157) [`7f56de7`](https://github.com/LedgerHQ/wallet-api/commit/7f56de7e147a59a7f383c19067aafcf33e6ca2dc) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Added EIP-1559 support to the ethereum family transaction object

## 0.16.0

### Minor Changes

- [#148](https://github.com/LedgerHQ/wallet-api/pull/148) [`900319a`](https://github.com/LedgerHQ/wallet-api/commit/900319ada2377c2660f7bf43fdaf6718bbc63602) Thanks [@RamyEB](https://github.com/RamyEB)! - support cardano family

- [#133](https://github.com/LedgerHQ/wallet-api/pull/133) [`bb79e38`](https://github.com/LedgerHQ/wallet-api/commit/bb79e3863020f48ae90c12922a06ab429d44a569) Thanks [@RamyEB](https://github.com/RamyEB)! - support elrond family

- [#132](https://github.com/LedgerHQ/wallet-api/pull/132) [`c7ffb18`](https://github.com/LedgerHQ/wallet-api/commit/c7ffb182a5d895d7c60a9ecfddf1ab0066b20408) Thanks [@RamyEB](https://github.com/RamyEB)! - support solana family

- [#131](https://github.com/LedgerHQ/wallet-api/pull/131) [`3b42a93`](https://github.com/LedgerHQ/wallet-api/commit/3b42a935d701a346cc418f078945011109c9e9ae) Thanks [@JunichiSugiura](https://github.com/JunichiSugiura)! - Support Neo family

- [#130](https://github.com/LedgerHQ/wallet-api/pull/130) [`fa9508e`](https://github.com/LedgerHQ/wallet-api/commit/fa9508e23314a0060028f99febf0373d463e0941) Thanks [@JunichiSugiura](https://github.com/JunichiSugiura)! - Support Near family

### Patch Changes

- [#147](https://github.com/LedgerHQ/wallet-api/pull/147) [`3420226`](https://github.com/LedgerHQ/wallet-api/commit/3420226c6c932f83153893ff2acb5a7bff495faf) Thanks [@JunichiSugiura](https://github.com/JunichiSugiura)! - Add (de)serializer tests for Near and Neo family

## 0.15.0

### Minor Changes

- [#122](https://github.com/LedgerHQ/wallet-api/pull/122) [`10f0321`](https://github.com/LedgerHQ/wallet-api/commit/10f03217bc435c7e9af3de614940c80a65752a1d) Thanks [@JunichiSugiura](https://github.com/JunichiSugiura)! - Support OP_RETURN data in Bitcoin transaction

## 0.14.0

### Minor Changes

- [#119](https://github.com/LedgerHQ/wallet-api/pull/119) [`331a0af`](https://github.com/LedgerHQ/wallet-api/commit/331a0af27d2aa2af6d8e2d6f5a3ea0c4a0ca43ac) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Backported exchange capabilities from platform API

## 0.13.0

### Minor Changes

- [#110](https://github.com/LedgerHQ/wallet-api/pull/110) [`17560c6`](https://github.com/LedgerHQ/wallet-api/commit/17560c643fac448b3b49f35244472dce97c454e0) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Added simple storage API permission and error

## 0.12.0

### Minor Changes

- [#48](https://github.com/LedgerHQ/wallet-api/pull/48) [`c1a5cb2`](https://github.com/LedgerHQ/wallet-api/commit/c1a5cb23f72b7f741d4072e73fd2d3718776e407) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - add storage module

- [#91](https://github.com/LedgerHQ/wallet-api/pull/91) [`cf6537a`](https://github.com/LedgerHQ/wallet-api/commit/cf6537a7c8824eb5732fa94b6785b15644047a3b) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - add wallet module including info and userId methods. Moving capabilities in this new module

## 0.11.0

### Minor Changes

- [#86](https://github.com/LedgerHQ/wallet-api/pull/86) [`4eb4024`](https://github.com/LedgerHQ/wallet-api/commit/4eb4024e9c8bde5cbd416778c72a11f5fb041d69) Thanks [@Justkant](https://github.com/Justkant)! - feat(core): export FAMILIES const

### Patch Changes

- [#77](https://github.com/LedgerHQ/wallet-api/pull/77) [`e80df07`](https://github.com/LedgerHQ/wallet-api/commit/e80df07ea1efe03f815f3fd3b45b93d9bfbf9ed3) Thanks [@chabroA](https://github.com/chabroA)! - fix type on server handlers to match signature on client side

## 0.10.0

### Minor Changes

- [#69](https://github.com/LedgerHQ/wallet-api/pull/69) [`22465a1`](https://github.com/LedgerHQ/wallet-api/commit/22465a17057ba07454485356bd8e0c043432989a) Thanks [@chabroA](https://github.com/chabroA)! - Add bitcoin module with getXPub method

## 0.9.2

### Patch Changes

- [`ec07069`](https://github.com/LedgerHQ/wallet-api/commit/ec07069b2a5c0ed455df17aaac5e9690a73896c3) Thanks [@Justkant](https://github.com/Justkant)! - fix: WindowMessageTransport for android webview

## 0.9.1

### Patch Changes

- [`10a732e`](https://github.com/LedgerHQ/wallet-api/commit/10a732e5986e482077b28679b7a68c078e9c4884) Thanks [@Justkant](https://github.com/Justkant)! - fix: rename nanoFTS to stax

## 0.9.0

### Minor Changes

- [#70](https://github.com/LedgerHQ/wallet-api/pull/70) [`4c75e55`](https://github.com/LedgerHQ/wallet-api/commit/4c75e55da8bffd1a76e97bb3f3eb48dab56223f8) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Refactored error strategy to have two levels of error protocol

## 0.8.0

### Minor Changes

- [#51](https://github.com/LedgerHQ/wallet-api/pull/51) [`fcb24f5`](https://github.com/LedgerHQ/wallet-api/commit/fcb24f541ad04698185ad7a58280513d42d2669f) Thanks [@Justkant](https://github.com/Justkant)! - refactor: deviceId to transportId

- [#52](https://github.com/LedgerHQ/wallet-api/pull/52) [`0dd40b3`](https://github.com/LedgerHQ/wallet-api/commit/0dd40b31c74fe2fa5f87d2df47944aa5fe652a9a) Thanks [@Justkant](https://github.com/Justkant)! - feat: add optional params to device.transport

## 0.7.0

### Minor Changes

- [#41](https://github.com/LedgerHQ/wallet-api/pull/41) [`4572761`](https://github.com/LedgerHQ/wallet-api/commit/45727617dd415589f39fe7fcd6474a4ec681b0ce) Thanks [@Justkant](https://github.com/Justkant)! - feat: device.transport support

## 0.6.0

### Minor Changes

- [#37](https://github.com/LedgerHQ/wallet-api/pull/37) [`016d399`](https://github.com/LedgerHQ/wallet-api/commit/016d399d9e1daa98eae30dc1050c4c5bf44980c6) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - fixed errors; added permissions

## 0.5.3

### Patch Changes

- [`c0913d5`](https://github.com/LedgerHQ/wallet-api/commit/c0913d517f2aab12e3a4054329b26ef4cdedd4f6) Thanks [@Justkant](https://github.com/Justkant)! - Revert "fix: use zod nativeEnum for currencies"

## 0.5.2

### Patch Changes

- [`da17a69`](https://github.com/LedgerHQ/wallet-api/commit/da17a691fc8534190c5839b5b38a9cdae8591914) Thanks [@Justkant](https://github.com/Justkant)! - fix: TokenCurrency parent should be a string

## 0.5.1

### Patch Changes

- [`c26f86a`](https://github.com/LedgerHQ/wallet-api/commit/c26f86abdd5685fd8a7f06a135633b2bd9ea5765) Thanks [@Justkant](https://github.com/Justkant)! - fix: use nativeEnum for currencies

## 0.5.0

### Minor Changes

- [`4a91ced`](https://github.com/LedgerHQ/wallet-api/commit/4a91cede76d82d14c6c4f15fa112e5e20244d9bb) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Reworked type system

## 0.4.0

### Minor Changes

- [`6382409`](https://github.com/LedgerHQ/wallet-api/commit/6382409a7a8eae0a2eb759da418f6666ed890f2c) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Added WalletAPIClient handlers

## 0.3.0

### Minor Changes

- [#27](https://github.com/LedgerHQ/wallet-api/pull/27) [`933e0e2`](https://github.com/LedgerHQ/wallet-api/commit/933e0e29853a22328bc9e193f0de968a05d4593e) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Reintroduced WalletAPIClient

## 0.2.0

### Minor Changes

- [#23](https://github.com/LedgerHQ/wallet-api/pull/23) [`3125934`](https://github.com/LedgerHQ/wallet-api/commit/3125934f3137f292231c59df1d1fa7d220a10eb7) Thanks [@IAmMorrow](https://github.com/IAmMorrow)! - Implemented most of the wallet-api-server.
