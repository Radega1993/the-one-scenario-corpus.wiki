[Home](../Home.md) · [Scenario Families](README.md) · [Maps](../05-maps-and-map-generation/README.md) · [Traffic Profiles](../07-traffic-profiles/README.md) · [Running Simulations](../08-running-simulations/README.md)

# Stress / control family (`07_stress_controls`)

Protocol stress and control scenarios on a single synthetic grid map. This family is **not** part of the environmental paper corpus in `corpus_v1/`.

## Role in the benchmark

The stress/control family isolates **routing and traffic extremes** on a controlled artificial topology. Scenarios stress message size and rate, TTL windows, buffer size, transmit speed, congestion, and burst traffic — without geographic confounds from OSM extracts.

Use this family to probe protocol behaviour under overload; do **not** interpret results as realistic urban, rural, or social mobility.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `07_stress_controls` |
| Map | `ControlCompactGrid` |
| Map type | Synthetic grid |
| `worldSize` | 2000 × 1700 m |
| Main movement models | ShortestPathMapBasedMovement |
| Corpus role | **Stress / control only** (not environmental corpus) |

![ControlCompactGrid synthetic grid](../../assets/maps/ControlCompactGrid.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Regular synthetic grid; uniform node degree; no OSM bias |
| Mobility compatibility | Single-group SPMM on `roads.wkt`; parameters tuned for stress levers |
| Expected DTN/OppNet behaviour | Extreme load, drops, and timeouts under TP10 Storm; useful for protocol stress tests |
| Main limitation | **Not ecologically valid** — not comparable to environmental families without careful framing |

## Base scenarios

Fifteen structural stress scenarios (`T1`–`T15`), each defined directly under `stress_controls/` (there is no separate `base_scenarios/07_stress_controls/` tree).

| Scenario ID | Scenario name | Purpose |
|-------------|---------------|---------|
| T1 | ManySmallMsgs_HighRate | Many small messages, high creation rate |
| T2 | FewHugeMsgs_LowRate | Few large messages, low rate |
| T3 | MixedBimodal_SmallAndLarge | Bimodal message size mix |
| T4 | VeryShortTtl_5to10min | Very short TTL (5–10 min) |
| T5 | VeryLongTtl_6to24h | Very long TTL (6–24 h) |
| T6 | UniformSources_RandomFromTo | Uniform random sources/sinks |
| T7 | TargetedToHubs_FewDestinations | Traffic concentrated on few hubs |
| T8 | BurstTraffic_TimeWindows | Bursts in time windows |
| T9 | BufferStress_SmallBufferHighTraffic | Small buffer under high traffic |
| T10 | HighRateLowSpeed_Congestion | High rate + low speed (congestion) |
| T11 | TTL_1min | 1 minute TTL extreme |
| T12 | TTL_Infinite_Buffer200M | Infinite TTL, large buffer |
| T13 | Buffer_256k | 256 KB buffer limit |
| T14 | Buffer_200M | 200 MB buffer |
| T15 | TransmitSpeed_256k | Low transmit speed (256 kbps) |

## Movement models

- **ShortestPathMapBasedMovement** on `data/ControlCompactGrid/roads.wkt` for all scenarios.
- **EpidemicRouter** is the default router in the stress set (protocol overlays may be applied in experiment phases).
- Host count, buffer, speed, `waitTime`, and `Events*` blocks differ per scenario to create distinct stress axes.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Synthetic street grid (`mapFile1`) |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | POI layers (synthetic placement) |
| `A_control_route.wkt` | Optional figure asset (no `routeFile` in stress `.settings`) |

Canonical: `scenarios/maps/wkt/ControlCompactGrid/`. Runtime: `data/ControlCompactGrid/`.

## Traffic profile expansion

Unlike environmental families (12 TPs in `corpus_v1/`), the stress tree uses a **reduced TP overlay**:

| Profile | Role in stress set |
|---------|-------------------|
| TP01 Baseline | Reference traffic overlay on each T* base |
| TP10 Storm | High-rate / large-message storm overlay |

- **Location:** `scenarios/stress_controls/` only — **not** under `corpus_v1/`.
- **Count:** 15 bases × 2 profiles = **30** `.settings` files.

Run stress corpus separately:

```bash
python3 scenarios/analysis/run_all_scenarios.py --corpus stress_controls --dry-run
```

## Validation status

Map assets validated via the global map pipeline (`validate_maps.py`, `map_inventory.csv`). Synthetic grid status: **PASS** in `scenarios/analysis/reports/maps/map_assets_final_validation.md`.

Install and smoke test:

```bash
bash scenarios/setup/bootstrap_maps.sh --install
./one.sh scenarios/stress_controls/T1_ManySmallMsgs_HighRate__TP01_Baseline.settings
```

There is no dedicated `finalize_control_compact_grid.py`; stress scenarios rely on the shared WKT under `scenarios/maps/wkt/ControlCompactGrid/`.

## Notes for the paper

The stress/control family (`07_stress_controls`, map `ControlCompactGrid`) is **excluded from the 540-scenario environmental benchmark** in `corpus_v1/`. It provides a synthetic laboratory for protocol stress (buffers, TTL, traffic storms) without claiming representativeness of real-world environments. When reporting combined totals, distinguish **585 environmental** settings from **30 stress** settings (**615** active overall).

## Corpus size

15 stress bases × 2 traffic profiles (TP01, TP10) = **30** settings in `scenarios/stress_controls/`.
