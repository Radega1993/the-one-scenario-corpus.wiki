# Vehicles family (`03_vehicles`)

Vehicle-centric mobility on a single Midtown Manhattan OSM grid extract.

## Role in the benchmark

The vehicles family models **road-constrained carriers**: taxis (`MapRouteMovement`), buses on orthogonal routes, and optional car-ownership workday subsets. It targets **structured corridor mobility** and faster encounter dynamics on a grid-like drive network.

## Assigned map

| Field | Value |
|-------|--------|
| Family ID | `03_vehicles` |
| Map | `ManhattanMidtownGrid` |
| Map type | OSM urban grid / vehicle-oriented |
| `worldSize` | 2500 × 2366 m |
| Main movement models | MapRouteMovement, BusMovement, WorkingDayMovement |
| Corpus role | Environmental corpus |

![ManhattanMidtownGrid map](assets/maps/ManhattanMidtownGrid.png)

**Visual legend:** Blue lines = road/trail graph. Solid coloured routes = resolved graph paths. Dotted lines = stop-order references. Points = POIs.

## Why this map fits this family

| Criterion | Justification |
|-----------|---------------|
| Spatial archetype | Regular urban grid for vehicle routing |
| Mobility compatibility | Route-based taxis/buses; POI workday in V4/V5 |
| Expected DTN/OppNet behaviour | Repeated corridor contacts; axis-separated A/B routes |
| Main limitation | Single US grid; figure rotation is display-only |

## Base scenarios

| Base ID | Purpose | Hosts (TP01) | Main lever | Detail |
|---------|---------|---------------:|------------|--------|
| `V1_TaxiLow_ManhattanMidtownGrid` | Few fast taxis | 5 | MapRouteMovement | [V1](#v1-taxi-low) |
| `V2_TaxiHigh_ManhattanMidtownGrid` | Many taxis | 26 | High taxi density | [V2](#v2-taxi-high) |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid` | Bus-only carriers | 9 | A/B vehicle routes | [V3](#v3-bus-only-carriers) |
| `V4_CarOwnership_0_ManhattanMidtownGrid` | WDM, no cars | 81 | `ownCarProb=0` | [V4](#v4-car-ownership-0) |
| `V5_CarOwnership_100_ManhattanMidtownGrid` | WDM, full cars | 82 | `ownCarProb=1` | [V5](#v5-car-ownership-100) |

## Movement models

- **MapRouteMovement:** taxis on `A_vehicle_route.wkt`.
- **BusMovement:** V3 on `A_vehicle_route.wkt` / `B_vehicle_route.wkt`.
- **WorkingDayMovement:** V4/V5 with POI files.
- **Legacy:** `A_bus.wkt` / `B_bus.wkt` are not on disk; corpus uses `*_vehicle_route.wkt`.

## WKT assets

| File | Role |
|------|------|
| `roads.wkt` | Drive network |
| `A_vehicle_route.wkt`, `B_vehicle_route.wkt` | Vehicle waypoints |
| `A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt` | V4/V5 POIs |

Canonical: `scenarios/maps/wkt/ManhattanMidtownGrid/`. Runtime: `data/ManhattanMidtownGrid/`.

## Traffic profile expansion

- **Base:** `scenarios/base_scenarios/03_vehicles/` — 5 scenarios.
- **Corpus:** `scenarios/corpus_v1/03_vehicles/` — × 12 TP → **60** settings.

Routing and spatial metrics use overlays (`routing_contact_reports_overrides.txt`, `spatial_occupancy_reports_overrides.txt`) and CSVs under `scenarios/analysis/data/`.

## Scenario documentation

Each base has **12 traffic-profile variants**. Tables: manifest traffic params, **delivery / latency / overhead / drop** (`output_metrics.csv`), **`coverage_road_cells_pct`** (`spatial_occupancy_metrics.csv`). Heatmaps: analysis pipeline (`--zoom-mode roads`).

## V1 — Taxi Low {#v1-taxi-low}

Few taxis with high speed on a single vehicle route.

**Main lever:** Low `nrofHosts`, MapRouteMovement, high speed

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 5 |
| Model | MapRouteMovement |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `V1_TaxiLow_ManhattanMidtownGrid__TP01_Baseline` | TP01 | 5 | 7200 | 60, 120 | 50k, 150k | 0.9588 | 1525.7 | 4.0 | 1.73 | 17.76 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP02_LowLoad` | TP02 | 5 | 21600 | 300, 600 | 10k, 100k | 0.9688 | 838.2 | 3.0 | 0.00 | 17.69 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP03_ManySmall` | TP03 | 5 | 7200 | 10, 30 | 1k, 10k | 0.9387 | 3144.9 | 1.7 | 0.00 | 17.69 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP04_FewLarge` | TP04 | 5 | 14400 | 180, 300 | 500k, 2M | 0.5410 | 4744.1 | 2.6 | 1.79 | 17.69 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP05_CriticalTTL` | TP05 | 5 | 5 | 60, 120 | 10k, 100k | 0.2515 | 125.0 | 3.1 | 1.77 | 17.76 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP06_OneToMany` | TP06 | 5 | 7200 | 30, 60 | 10k, 100k | 0.9247 | 1503.9 | 3.7 | 1.70 | 17.61 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP07_BurstWindow` | TP07 | 5 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 4463.0 | 2.5 | 0.00 | 17.31 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP08_HubTarget` | TP08 | 5 | 7200 | 30, 60 | 50k, 150k | 0.8948 | 3613.1 | 3.2 | 2.28 | 17.61 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP09_Bimodal` | TP09 | 5 | 7200 | 60, 120 | 10k, 50k | 0.8149 | 4333.9 | 2.3 | 1.93 | 17.76 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP10_Storm` | TP10 | 5 | 60 | 5, 10 | 100k, 500k | 0.2038 | 1302.7 | 0.6 | 1.05 | 17.54 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP11_ManyToOne` | TP11 | 5 | 7200 | 30, 60 | 10k, 100k | 0.8773 | 2463.4 | 5.0 | 3.16 | 17.61 |
| `V1_TaxiLow_ManhattanMidtownGrid__TP12_GroupToGroup` | TP12 | 5 | 7200 | 60, 120 | 50k, 150k | 0.9734 | 1501.8 | 3.9 | 1.82 | 17.54 |

### Spatial heatmaps

**TP01 — Baseline**

![V1_TaxiLow_ManhattanMidtownGrid__TP01_Baseline](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP01_Baseline.png)

**TP02 — LowLoad**

![V1_TaxiLow_ManhattanMidtownGrid__TP02_LowLoad](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP02_LowLoad.png)

**TP03 — ManySmall**

![V1_TaxiLow_ManhattanMidtownGrid__TP03_ManySmall](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP03_ManySmall.png)

**TP04 — FewLarge**

![V1_TaxiLow_ManhattanMidtownGrid__TP04_FewLarge](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![V1_TaxiLow_ManhattanMidtownGrid__TP05_CriticalTTL](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![V1_TaxiLow_ManhattanMidtownGrid__TP06_OneToMany](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP06_OneToMany.png)

**TP07 — BurstWindow**

![V1_TaxiLow_ManhattanMidtownGrid__TP07_BurstWindow](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP07_BurstWindow.png)

**TP08 — HubTarget**

![V1_TaxiLow_ManhattanMidtownGrid__TP08_HubTarget](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP08_HubTarget.png)

**TP09 — Bimodal**

![V1_TaxiLow_ManhattanMidtownGrid__TP09_Bimodal](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP09_Bimodal.png)

**TP10 — Storm**

![V1_TaxiLow_ManhattanMidtownGrid__TP10_Storm](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP10_Storm.png)

**TP11 — ManyToOne**

![V1_TaxiLow_ManhattanMidtownGrid__TP11_ManyToOne](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![V1_TaxiLow_ManhattanMidtownGrid__TP12_GroupToGroup](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGrid/V1_TaxiLow_ManhattanMidtownGrid__TP12_GroupToGroup.png)

### Interpretation

Sparse taxis sample a narrow set of grid corridors; road coverage is low but contacts are fast when routes overlap.

## V2 — Taxi High {#v2-taxi-high}

Many taxis with short stops — frequent corridor encounters.

**Main lever:** High taxi count, low `waitTime`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 26 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `V2_TaxiHigh_ManhattanMidtownGrid__TP01_Baseline` | TP01 | 26 | 7200 | 60, 120 | 50k, 150k | 0.9979 | 233.1 | 23.9 | 0.00 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP02_LowLoad` | TP02 | 26 | 21600 | 300, 600 | 10k, 100k | 0.9896 | 219.8 | 24.0 | 0.00 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP03_ManySmall` | TP03 | 26 | 7200 | 10, 30 | 1k, 10k | 0.9964 | 248.0 | 24.0 | 0.00 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP04_FewLarge` | TP04 | 26 | 14400 | 180, 300 | 500k, 2M | 0.8889 | 457.7 | 393.4 | 343.89 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP05_CriticalTTL` | TP05 | 26 | 5 | 60, 120 | 10k, 100k | 0.6294 | 115.9 | 22.0 | 14.76 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP06_OneToMany` | TP06 | 26 | 7200 | 30, 60 | 10k, 100k | 0.9938 | 251.9 | 42.4 | 19.29 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP07_BurstWindow` | TP07 | 26 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 274.9 | 24.0 | 0.00 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP08_HubTarget` | TP08 | 26 | 7200 | 30, 60 | 50k, 150k | 0.9701 | 339.9 | 314.2 | 292.60 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP09_Bimodal` | TP09 | 26 | 7200 | 60, 120 | 10k, 50k | 0.9293 | 577.3 | 326.0 | 287.67 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP10_Storm` | TP10 | 26 | 60 | 5, 10 | 100k, 500k | 0.9331 | 531.0 | 48.9 | 45.97 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP11_ManyToOne` | TP11 | 26 | 7200 | 30, 60 | 10k, 100k | 0.9928 | 237.3 | 63.4 | 40.94 | 18.07 |
| `V2_TaxiHigh_ManhattanMidtownGrid__TP12_GroupToGroup` | TP12 | 26 | 7200 | 60, 120 | 50k, 150k | 0.9939 | 222.3 | 24.0 | 0.01 | 18.07 |

### Spatial heatmaps

**TP01 — Baseline**

![V2_TaxiHigh_ManhattanMidtownGrid__TP01_Baseline](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP01_Baseline.png)

**TP02 — LowLoad**

![V2_TaxiHigh_ManhattanMidtownGrid__TP02_LowLoad](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP02_LowLoad.png)

**TP03 — ManySmall**

![V2_TaxiHigh_ManhattanMidtownGrid__TP03_ManySmall](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP03_ManySmall.png)

**TP04 — FewLarge**

![V2_TaxiHigh_ManhattanMidtownGrid__TP04_FewLarge](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![V2_TaxiHigh_ManhattanMidtownGrid__TP05_CriticalTTL](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![V2_TaxiHigh_ManhattanMidtownGrid__TP06_OneToMany](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP06_OneToMany.png)

**TP07 — BurstWindow**

![V2_TaxiHigh_ManhattanMidtownGrid__TP07_BurstWindow](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP07_BurstWindow.png)

**TP08 — HubTarget**

![V2_TaxiHigh_ManhattanMidtownGrid__TP08_HubTarget](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP08_HubTarget.png)

**TP09 — Bimodal**

![V2_TaxiHigh_ManhattanMidtownGrid__TP09_Bimodal](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP09_Bimodal.png)

**TP10 — Storm**

![V2_TaxiHigh_ManhattanMidtownGrid__TP10_Storm](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP10_Storm.png)

**TP11 — ManyToOne**

![V2_TaxiHigh_ManhattanMidtownGrid__TP11_ManyToOne](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![V2_TaxiHigh_ManhattanMidtownGrid__TP12_GroupToGroup](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGrid/V2_TaxiHigh_ManhattanMidtownGrid__TP12_GroupToGroup.png)

### Interpretation

Higher host count increases visited road cells and delivery under baseline; storm TPs stress buffers along A/B routes.

## V3 — Bus Only Carriers {#v3-bus-only-carriers}

Two bus groups on orthogonal vehicle routes (no pedestrians).

**Main lever:** BusMovement on `A_vehicle_route` / `B_vehicle_route`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 9 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP01_Baseline` | TP01 | 9 | 7200 | 60, 120 | 50k, 150k | 0.9918 | 858.4 | 7.0 | 0.00 | 26.00 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP02_LowLoad` | TP02 | 9 | 21600 | 300, 600 | 10k, 100k | 0.9895 | 779.1 | 6.9 | 0.00 | 26.00 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP03_ManySmall` | TP03 | 9 | 7200 | 10, 30 | 1k, 10k | 0.9704 | 1234.3 | 6.3 | 0.00 | 26.00 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP04_FewLarge` | TP04 | 9 | 14400 | 180, 300 | 500k, 2M | 0.8956 | 1678.6 | 15.2 | 12.65 | 26.08 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP05_CriticalTTL` | TP05 | 9 | 5 | 60, 120 | 10k, 100k | 0.2140 | 140.2 | 5.9 | 2.26 | 26.00 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP06_OneToMany` | TP06 | 9 | 7200 | 30, 60 | 10k, 100k | 0.9876 | 894.8 | 7.5 | 0.61 | 26.23 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP07_BurstWindow` | TP07 | 9 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 1274.9 | 7.0 | 0.00 | 26.08 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP08_HubTarget` | TP08 | 9 | 7200 | 30, 60 | 50k, 150k | 0.9598 | 1335.7 | 19.2 | 14.95 | 26.23 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP09_Bimodal` | TP09 | 9 | 7200 | 60, 120 | 10k, 50k | 0.9297 | 2447.6 | 9.7 | 6.74 | 26.08 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP10_Storm` | TP10 | 9 | 60 | 5, 10 | 100k, 500k | 0.6712 | 1209.5 | 1.5 | 1.86 | 26.00 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP11_ManyToOne` | TP11 | 9 | 7200 | 30, 60 | 10k, 100k | 0.9701 | 989.2 | 8.9 | 2.28 | 26.23 |
| `V3_BusOnlyCarriers_ManhattanMidtownGrid__TP12_GroupToGroup` | TP12 | 9 | 7200 | 60, 120 | 50k, 150k | 0.9918 | 833.7 | 7.0 | 0.00 | 26.08 |

### Spatial heatmaps

**TP01 — Baseline**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP01_Baseline](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP01_Baseline.png)

**TP02 — LowLoad**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP02_LowLoad](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP02_LowLoad.png)

**TP03 — ManySmall**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP03_ManySmall](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP03_ManySmall.png)

**TP04 — FewLarge**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP04_FewLarge](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP05_CriticalTTL](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP06_OneToMany](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP06_OneToMany.png)

**TP07 — BurstWindow**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP07_BurstWindow](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP07_BurstWindow.png)

**TP08 — HubTarget**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP08_HubTarget](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP08_HubTarget.png)

**TP09 — Bimodal**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP09_Bimodal](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP09_Bimodal.png)

**TP10 — Storm**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP10_Storm](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP10_Storm.png)

**TP11 — ManyToOne**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP11_ManyToOne](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![V3_BusOnlyCarriers_ManhattanMidtownGrid__TP12_GroupToGroup](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGrid__TP12_GroupToGroup.png)

### Interpretation

Heatmaps highlight axis-aligned bus corridors; coverage is route-limited by design.

## V4 — Car Ownership 0% {#v4-car-ownership-0}

Working-day pedestrians with `ownCarProb=0` (bus-oriented).

**Main lever:** WDM + POIs, no private cars

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 81 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.4268 | 11364.5 | 80.1 | 0.00 | 50.94 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.4583 | 10594.3 | 81.5 | 0.00 | 50.94 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.4337 | 12049.2 | 75.0 | 0.00 | 52.76 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.2793 | 11026.5 | 1115.8 | 300.50 | 49.74 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP05_CriticalTTL` | TP05 | 81 | 5 | 60, 120 | 10k, 100k | 0.0203 | 43.7 | 64.1 | 2.29 | 50.94 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6412 | 8006.7 | 319.5 | 158.74 | 53.36 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.5902 | 18620.0 | 79.4 | 0.00 | 52.08 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.4258 | 9420.7 | 766.4 | 301.17 | 53.36 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.2857 | 11986.1 | 784.4 | 210.17 | 51.02 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.0960 | 1541.9 | 299.1 | 29.55 | 55.71 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6196 | 8084.4 | 51.3 | 0.00 | 53.36 |
| `V4_CarOwnership_0_ManhattanMidtownGrid__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.6708 | 7718.9 | 136.3 | 43.17 | 50.87 |

### Spatial heatmaps

**TP01 — Baseline**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP01_Baseline](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP01_Baseline.png)

**TP02 — LowLoad**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP02_LowLoad](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP02_LowLoad.png)

**TP03 — ManySmall**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP03_ManySmall](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP03_ManySmall.png)

**TP04 — FewLarge**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP04_FewLarge](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP05_CriticalTTL](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP06_OneToMany](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP06_OneToMany.png)

**TP07 — BurstWindow**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP07_BurstWindow](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP07_BurstWindow.png)

**TP08 — HubTarget**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP08_HubTarget](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP08_HubTarget.png)

**TP09 — Bimodal**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP09_Bimodal](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP09_Bimodal.png)

**TP10 — Storm**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP10_Storm](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP10_Storm.png)

**TP11 — ManyToOne**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP11_ManyToOne](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![V4_CarOwnership_0_ManhattanMidtownGrid__TP12_GroupToGroup](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGrid__TP12_GroupToGroup.png)

### Interpretation

Combines grid POI mobility with vehicle-family map — spatial pattern resembles urban commuter corridors but on Manhattan grid.

## V5 — Car Ownership 100% {#v5-car-ownership-100}

Full car ownership workday variant on the same grid.

**Main lever:** WDM, `ownCarProb=1`

| Parameter | Value |
|-----------|-------|
| Hosts (TP01) | 82 |

### Traffic profiles and simulation results

| Scenario | TP | Hosts | TTL (min) | Event interval | Event size | Delivery | Latency (s) | Overhead | Drop % | Road coverage % |
|----------|-----|------:|----------:|------------------|------------|----------:|------------:|---------:|-------:|----------------:|
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP01_Baseline` | TP01 | 82 | 7200 | 60, 120 | 50k, 150k | 0.3450 | 16676.2 | 75.8 | 0.00 | 61.83 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP02_LowLoad` | TP02 | 82 | 21600 | 300, 600 | 10k, 100k | 0.4421 | 15058.3 | 87.9 | 0.00 | 61.75 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP03_ManySmall` | TP03 | 82 | 7200 | 10, 30 | 1k, 10k | 0.3084 | 15502.0 | 57.1 | 0.00 | 63.95 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP04_FewLarge` | TP04 | 82 | 14400 | 180, 300 | 500k, 2M | 0.2599 | 12092.7 | 112.8 | 17.67 | 62.13 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP05_CriticalTTL` | TP05 | 82 | 5 | 60, 120 | 10k, 100k | 0.0124 | 107.1 | 67.7 | 1.83 | 61.83 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP06_OneToMany` | TP06 | 82 | 7200 | 30, 60 | 10k, 100k | 0.5990 | 12521.3 | 75.4 | 2.64 | 64.55 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP07_BurstWindow` | TP07 | 82 | 7200 | 5, 15 | 50k, 150k | 0.3934 | 22864.0 | 78.9 | 0.00 | 63.49 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP08_HubTarget` | TP08 | 82 | 7200 | 30, 60 | 50k, 150k | 0.4299 | 15706.7 | 83.4 | 11.68 | 64.55 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP09_Bimodal` | TP09 | 82 | 7200 | 60, 120 | 10k, 50k | 0.2362 | 15916.3 | 106.0 | 14.35 | 61.83 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP10_Storm` | TP10 | 82 | 60 | 5, 10 | 100k, 500k | 0.0580 | 1357.1 | 63.7 | 4.57 | 63.19 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP11_ManyToOne` | TP11 | 82 | 7200 | 30, 60 | 10k, 100k | 0.7021 | 12851.6 | 37.4 | 0.00 | 64.55 |
| `V5_CarOwnership_100_ManhattanMidtownGrid__TP12_GroupToGroup` | TP12 | 82 | 7200 | 60, 120 | 50k, 150k | 0.5521 | 12198.8 | 78.7 | 0.00 | 61.45 |

### Spatial heatmaps

**TP01 — Baseline**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP01_Baseline](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP01_Baseline.png)

**TP02 — LowLoad**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP02_LowLoad](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP02_LowLoad.png)

**TP03 — ManySmall**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP03_ManySmall](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP03_ManySmall.png)

**TP04 — FewLarge**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP04_FewLarge](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP05_CriticalTTL](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP06_OneToMany](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP06_OneToMany.png)

**TP07 — BurstWindow**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP07_BurstWindow](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP07_BurstWindow.png)

**TP08 — HubTarget**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP08_HubTarget](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP08_HubTarget.png)

**TP09 — Bimodal**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP09_Bimodal](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP09_Bimodal.png)

**TP10 — Storm**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP10_Storm](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP10_Storm.png)

**TP11 — ManyToOne**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP11_ManyToOne](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![V5_CarOwnership_100_ManhattanMidtownGrid__TP12_GroupToGroup](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGrid__TP12_GroupToGroup.png)

### Interpretation

Differs from V4 mainly in car-use parameters; heatmaps and KPI tables show how ownership shifts office/commute timing on fixed topology.

## Validation status

```bash
scenarios/analysis/.venv/bin/python scenarios/setup/finalize_manhattan_midtown.py --apply --install
```

Report: `scenarios/analysis/reports/maps/ManhattanMidtownGrid_final_decision.md`  
  
QA figure (wiki): [validation](assets/vehicles/ManhattanMidtownGrid_validation.png)

## Notes for the paper

The vehicle family uses one OSM Midtown grid for all scenarios. It separates **route-following vehicular mobility** from pedestrian urban and campus families, enabling comparison of grid-constrained DTN behaviour under identical topology.

## Corpus size

5 base × 12 TP = **60** corpus settings in `corpus_v1/03_vehicles/` (plus 5 base files in `base_scenarios/03_vehicles/`).

## Data sources and reproduction

| Artifact | Path |
|----------|------|
| Manifest | `scenarios/corpus_v1/manifest.csv` |
| Routing KPIs | `scenarios/analysis/data/output_metrics.csv` |
| Spatial occupancy | `scenarios/analysis/data/spatial_occupancy_metrics.csv` |
| Per-run reports | `reports/{scenario}_*.csv` |

**Simulate one scenario:**

```bash
python3 scenarios/analysis/run_all_scenarios.py \
  --corpus corpus_v1 \
  --settings scenarios/corpus_v1/03_vehicles/V1_TaxiLow_ManhattanMidtownGrid__TP01_Baseline.settings \
  --extra-settings scenarios/analysis/overlays/routing_contact_reports_overrides.txt \
  --extra-settings scenarios/analysis/overlays/spatial_occupancy_reports_overrides.txt \
  --jobs 1 --timeout 21600
```

**Regenerate spatial analysis:**

```bash
venv/bin/python scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --families 03_vehicles \
  --zoom-mode roads
```

**Regenerate this wiki page:** `venv/bin/python scenarios/analysis/scripts/wiki_generate_family_pages.py --family 03_vehicles`

See also: [Traffic Profiles](06-Traffic-Profiles.md) · [Spatial Occupancy](13-Spatial-Occupancy.md) · [Scenario Families](05-Scenario-Families.md)
