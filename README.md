> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).

# How To Render Large Lists And Tables

This HarmonyOS PC sample demonstrates a sortable table of 10,000 rows built with ArkTS and ArkUI. Rows are rendered with LazyForEach from an IDataSource, keyed by id and version, and drawn by a @Reusable row component, so only the visible rows are built, scrolling reuses components, a sort keeps the scroll position and an edit updates a single row.

# Preview

<div>
  <img src="screenshots/1.png" width="24%" />
  <img src="screenshots/2.png" width="24%" />
  <img src="screenshots/3.png" width="24%" />
  <img src="screenshots/4.png" width="24%" />
</div>

# Use Cases

- Render 10,000 rows with LazyForEach and an IDataSource
- Reuse row components while scrolling with @Reusable and reuseId
- Sort by any column with onDataReloaded and keep the scroll position
- Update one row with onDataChange and a versioned key
- Jump to a row with ListScroller and track the first visible row
- Show how many row components were created and reused

# Technology

## Stack

- **Languages**: ArkTS, ArkUI
- **Frameworks**: HarmonyOS Stage Model
- **Tools**: DevEco Studio, Hvigor
- **Libraries**:
    - `@kit.ArkUI`
    - `@kit.AbilityKit`
    - `@kit.BasicServicesKit`
    - `@kit.CoreFileKit`
    - `@kit.PerformanceAnalysisKit`

## Required Permissions

- None

# Directory Structure

```
entry/
|   src/
|       main/
│   module.json5
│
├───ets
│   ├───common
│   │       Logger.ets
│   │
│   ├───components
│   │       RecordRowView.ets
│   │
│   ├───entryability
│   │       EntryAbility.ets
│   │
│   ├───entrybackupability
│   │       EntryBackupAbility.ets
│   │
│   ├───model
│   │       RecordDataSource.ets
│   │
│   └───pages
│           Index.ets

```

# Constraints and Restrictions

## Supported Device

- HUAWEI MateBook Pro S (HarmonyOS PC, 2in1)
- HarmonyOS PC (2in1) devices

# License

**How To Render Large Lists And Tables** is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.
