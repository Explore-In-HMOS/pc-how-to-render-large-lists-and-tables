# How To Render Large Lists And Tables

HarmonyOS PC codelab: a sortable table of 10,000 rows rendered with `LazyForEach` over an `IDataSource`, a `@Reusable` row component, sort that keeps the scroll position, single-row updates and a counter of created vs reused rows. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | HarmonyOS PC, `deviceTypes: ["2in1"]` |
| Language | ArkTS with ArkUI, Stage model |
| SDK | HarmonyOS 6.1.1(24), target and compatible (`build-profile.json5`); hvigor model 6.1.1 |
| Kits | ArkUI only for the sample logic |
| Permissions | None |
| Tested on | HUAWEI MateBook Pro S and other HarmonyOS PC (2in1) devices |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | Table screen: `ROW_COUNT`, sortable column headers, "Edit 3rd visible row", "Jump to row 5000", reuse stats, `List` with `LazyForEach`, `ListScroller`, `onScrollIndex` |
| `entry/src/main/ets/model/RecordDataSource.ets` | `RecordRow` model and `RecordDataSource implements IDataSource`: sort calls `onDataReloaded`, edits call `onDataChange(index)` |
| `entry/src/main/ets/components/RecordRowView.ets` | `@Reusable` row with `ReuseStats` created/reused counters |
| `entry/src/main/ets/common/Logger.ets` | `hilog` wrapper |

## How the list stays fast

- The `LazyForEach` key is `${row.id}_${row.version}`: bump `version` when a row changes so only that row rebuilds.
- Rows carry `.reuseId('recordRow')`. `aboutToAppear` runs only when a row is created; set new row data in `aboutToReuse`.
- Sorting reorders the data source and calls `onDataReloaded`, so the list keeps its scroll position. `cachedCount(10)` prebuilds rows off screen.

## Build and run

1. Open the repository root in DevEco Studio 6.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a HarmonyOS PC or the 2in1 emulator; resize the window to check the layout.

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
