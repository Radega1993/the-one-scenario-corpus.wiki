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
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP01_Baseline` | TP01 | 5 | 7200 | 60, 120 | 50k, 150k | 0.8103 | 4458.8 | 2.5 | 0.04 | 17.73 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP02_LowLoad` | TP02 | 5 | 21600 | 300, 600 | 10k, 100k | 0.9271 | 2054.0 | 2.8 | 0.00 | 17.48 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP03_ManySmall` | TP03 | 5 | 7200 | 10, 30 | 1k, 10k | 0.8135 | 6667.1 | 2.7 | 0.00 | 17.55 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP04_FewLarge` | TP04 | 5 | 14400 | 180, 300 | 500k, 2M | 0.5574 | 7600.1 | 4.8 | 3.02 | 17.48 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL` | TP05 | 5 | 5 | 60, 120 | 10k, 100k | 0.1505 | 122.0 | 2.5 | 1.37 | 17.73 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP06_OneToMany` | TP06 | 5 | 7200 | 30, 60 | 10k, 100k | 0.5155 | 5406.8 | 1.0 | 0.51 | 17.48 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow` | TP07 | 5 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 8048.2 | 6.0 | 2.99 | 17.61 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP08_HubTarget` | TP08 | 5 | 7200 | 30, 60 | 50k, 150k | 0.5887 | 3363.8 | 5.2 | 2.71 | 17.48 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP09_Bimodal` | TP09 | 5 | 7200 | 60, 120 | 10k, 50k | 0.6194 | 5628.2 | 3.1 | 2.31 | 17.73 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP10_Storm` | TP10 | 5 | 60 | 5, 10 | 100k, 500k | 0.1707 | 1119.8 | 2.1 | 1.29 | 17.36 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne` | TP11 | 5 | 7200 | 30, 60 | 10k, 100k | 0.6041 | 9310.9 | 11.5 | 5.75 | 17.48 |
| `V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup` | TP12 | 5 | 7200 | 60, 120 | 50k, 150k | 0.7546 | 2938.6 | 2.2 | 0.39 | 17.30 |

### Spatial heatmaps

**TP01 — Baseline**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP01_Baseline](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP01_Baseline.png)

**TP02 — LowLoad**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP02_LowLoad](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP02_LowLoad.png)

**TP03 — ManySmall**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP03_ManySmall](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP03_ManySmall.png)

**TP04 — FewLarge**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP04_FewLarge](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP06_OneToMany](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP06_OneToMany.png)

**TP07 — BurstWindow**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow.png)

**TP08 — HubTarget**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP08_HubTarget](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP08_HubTarget.png)

**TP09 — Bimodal**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP09_Bimodal](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP09_Bimodal.png)

**TP10 — Storm**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP10_Storm](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP10_Storm.png)

**TP11 — ManyToOne**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup](assets/vehicles/heatmaps/V1_TaxiLow_ManhattanMidtownGridMidtownGrid/V1_TaxiLow_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup.png)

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
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP01_Baseline` | TP01 | 26 | 7200 | 60, 120 | 50k, 150k | 0.9876 | 433.7 | 24.1 | 0.00 | 18.10 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP02_LowLoad` | TP02 | 26 | 21600 | 300, 600 | 10k, 100k | 0.9896 | 461.9 | 23.9 | 0.00 | 17.98 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP03_ManySmall` | TP03 | 26 | 7200 | 10, 30 | 1k, 10k | 0.9905 | 479.7 | 23.9 | 0.00 | 17.98 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP04_FewLarge` | TP04 | 26 | 14400 | 180, 300 | 500k, 2M | 0.8667 | 1074.6 | 329.5 | 279.91 | 18.04 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL` | TP05 | 26 | 5 | 60, 120 | 10k, 100k | 0.3292 | 131.4 | 20.5 | 7.73 | 18.10 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP06_OneToMany` | TP06 | 26 | 7200 | 30, 60 | 10k, 100k | 0.9742 | 498.7 | 41.1 | 17.14 | 18.04 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow` | TP07 | 26 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 571.4 | 24.0 | 0.00 | 18.10 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP08_HubTarget` | TP08 | 26 | 7200 | 30, 60 | 50k, 150k | 0.9289 | 770.2 | 283.0 | 250.73 | 18.04 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP09_Bimodal` | TP09 | 26 | 7200 | 60, 120 | 10k, 50k | 0.9190 | 1255.2 | 299.6 | 262.15 | 17.98 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP10_Storm` | TP10 | 26 | 60 | 5, 10 | 100k, 500k | 0.8403 | 994.3 | 40.8 | 34.65 | 17.91 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne` | TP11 | 26 | 7200 | 30, 60 | 10k, 100k | 0.9742 | 577.3 | 65.3 | 41.64 | 18.04 |
| `V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup` | TP12 | 26 | 7200 | 60, 120 | 50k, 150k | 0.9857 | 466.0 | 24.1 | 0.00 | 17.91 |

### Spatial heatmaps

**TP01 — Baseline**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP01_Baseline](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP01_Baseline.png)

**TP02 — LowLoad**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP02_LowLoad](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP02_LowLoad.png)

**TP03 — ManySmall**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP03_ManySmall](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP03_ManySmall.png)

**TP04 — FewLarge**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP04_FewLarge](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP06_OneToMany](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP06_OneToMany.png)

**TP07 — BurstWindow**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow.png)

**TP08 — HubTarget**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP08_HubTarget](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP08_HubTarget.png)

**TP09 — Bimodal**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP09_Bimodal](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP09_Bimodal.png)

**TP10 — Storm**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP10_Storm](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP10_Storm.png)

**TP11 — ManyToOne**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup](assets/vehicles/heatmaps/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid/V2_TaxiHigh_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup.png)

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
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP01_Baseline` | TP01 | 9 | 7200 | 60, 120 | 50k, 150k | 0.9630 | 1196.5 | 7.0 | 0.00 | 25.40 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP02_LowLoad` | TP02 | 9 | 21600 | 300, 600 | 10k, 100k | 0.9684 | 953.5 | 7.0 | 0.00 | 25.64 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP03_ManySmall` | TP03 | 9 | 7200 | 10, 30 | 1k, 10k | 0.9672 | 1810.6 | 6.7 | 0.00 | 26.07 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP04_FewLarge` | TP04 | 9 | 14400 | 180, 300 | 500k, 2M | 0.8352 | 1754.0 | 17.0 | 13.29 | 25.71 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL` | TP05 | 9 | 5 | 60, 120 | 10k, 100k | 0.1440 | 126.6 | 6.3 | 1.91 | 25.40 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP06_OneToMany` | TP06 | 9 | 7200 | 30, 60 | 10k, 100k | 0.9763 | 1309.2 | 7.2 | 0.36 | 25.71 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow` | TP07 | 9 | 7200 | 5, 15 | 50k, 150k | 1.0000 | 1636.0 | 7.0 | 0.00 | 25.64 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP08_HubTarget` | TP08 | 9 | 7200 | 30, 60 | 50k, 150k | 0.9423 | 1113.5 | 32.2 | 26.83 | 25.71 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP09_Bimodal` | TP09 | 9 | 7200 | 60, 120 | 10k, 50k | 0.9039 | 2680.7 | 16.8 | 13.59 | 25.58 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP10_Storm` | TP10 | 9 | 60 | 5, 10 | 100k, 500k | 0.5942 | 1517.1 | 2.7 | 2.44 | 25.58 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne` | TP11 | 9 | 7200 | 30, 60 | 10k, 100k | 0.9577 | 1308.5 | 13.2 | 6.34 | 25.71 |
| `V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup` | TP12 | 9 | 7200 | 60, 120 | 50k, 150k | 0.9796 | 1094.0 | 7.0 | 0.00 | 25.71 |

### Spatial heatmaps

**TP01 — Baseline**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP01_Baseline](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP01_Baseline.png)

**TP02 — LowLoad**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP02_LowLoad](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP02_LowLoad.png)

**TP03 — ManySmall**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP03_ManySmall](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP03_ManySmall.png)

**TP04 — FewLarge**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP04_FewLarge](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP06_OneToMany](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP06_OneToMany.png)

**TP07 — BurstWindow**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow.png)

**TP08 — HubTarget**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP08_HubTarget](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP08_HubTarget.png)

**TP09 — Bimodal**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP09_Bimodal](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP09_Bimodal.png)

**TP10 — Storm**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP10_Storm](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP10_Storm.png)

**TP11 — ManyToOne**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup](assets/vehicles/heatmaps/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid/V3_BusOnlyCarriers_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup.png)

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
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP01_Baseline` | TP01 | 81 | 7200 | 60, 120 | 50k, 150k | 0.4106 | 11168.9 | 80.9 | 0.00 | 48.22 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP02_LowLoad` | TP02 | 81 | 21600 | 300, 600 | 10k, 100k | 0.5313 | 8907.5 | 68.1 | 0.00 | 48.22 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP03_ManySmall` | TP03 | 81 | 7200 | 10, 30 | 1k, 10k | 0.3954 | 10856.9 | 75.1 | 0.00 | 49.20 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP04_FewLarge` | TP04 | 81 | 14400 | 180, 300 | 500k, 2M | 0.2458 | 10159.8 | 965.2 | 225.51 | 46.44 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL` | TP05 | 81 | 5 | 60, 120 | 10k, 100k | 0.0142 | 41.3 | 71.1 | 2.01 | 48.22 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP06_OneToMany` | TP06 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6289 | 7298.0 | 157.3 | 53.30 | 50.37 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow` | TP07 | 81 | 7200 | 5, 15 | 50k, 150k | 0.6120 | 16578.0 | 77.9 | 0.00 | 48.71 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP08_HubTarget` | TP08 | 81 | 7200 | 30, 60 | 50k, 150k | 0.4227 | 9196.3 | 453.2 | 166.69 | 50.37 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP09_Bimodal` | TP09 | 81 | 7200 | 60, 120 | 10k, 50k | 0.3095 | 11385.5 | 684.7 | 198.15 | 48.10 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP10_Storm` | TP10 | 81 | 60 | 5, 10 | 100k, 500k | 0.1040 | 1672.8 | 198.2 | 21.48 | 52.94 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne` | TP11 | 81 | 7200 | 30, 60 | 10k, 100k | 0.6258 | 6903.5 | 51.2 | 0.00 | 50.37 |
| `V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup` | TP12 | 81 | 7200 | 60, 120 | 50k, 150k | 0.6748 | 6778.7 | 169.7 | 65.16 | 48.65 |

### Spatial heatmaps

**TP01 — Baseline**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP01_Baseline](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP01_Baseline.png)

**TP02 — LowLoad**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP02_LowLoad](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP02_LowLoad.png)

**TP03 — ManySmall**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP03_ManySmall](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP03_ManySmall.png)

**TP04 — FewLarge**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP04_FewLarge](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP06_OneToMany](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP06_OneToMany.png)

**TP07 — BurstWindow**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow.png)

**TP08 — HubTarget**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP08_HubTarget](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP08_HubTarget.png)

**TP09 — Bimodal**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP09_Bimodal](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP09_Bimodal.png)

**TP10 — Storm**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP10_Storm](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP10_Storm.png)

**TP11 — ManyToOne**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup](assets/vehicles/heatmaps/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid/V4_CarOwnership_0_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup.png)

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
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP01_Baseline` | TP01 | 82 | 7200 | 60, 120 | 50k, 150k | 0.4835 | 12478.9 | 78.9 | 0.00 | 61.60 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP02_LowLoad` | TP02 | 82 | 21600 | 300, 600 | 10k, 100k | 0.4105 | 10040.4 | 95.6 | 0.00 | 60.12 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP03_ManySmall` | TP03 | 82 | 7200 | 10, 30 | 1k, 10k | 0.3962 | 12374.2 | 63.1 | 0.00 | 61.23 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP04_FewLarge` | TP04 | 82 | 14400 | 180, 300 | 500k, 2M | 0.2938 | 14664.2 | 344.2 | 86.40 | 61.29 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL` | TP05 | 82 | 5 | 60, 120 | 10k, 100k | 0.0124 | 127.5 | 74.0 | 1.91 | 61.60 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP06_OneToMany` | TP06 | 82 | 7200 | 30, 60 | 10k, 100k | 0.6247 | 8802.3 | 71.3 | 1.79 | 60.12 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow` | TP07 | 82 | 7200 | 5, 15 | 50k, 150k | 0.4571 | 17343.3 | 81.3 | 0.00 | 57.55 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP08_HubTarget` | TP08 | 82 | 7200 | 30, 60 | 50k, 150k | 0.4794 | 12445.5 | 67.0 | 6.38 | 60.12 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP09_Bimodal` | TP09 | 82 | 7200 | 60, 120 | 10k, 50k | 0.3517 | 12549.7 | 175.9 | 44.74 | 61.60 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP10_Storm` | TP10 | 82 | 60 | 5, 10 | 100k, 500k | 0.1203 | 1612.5 | 52.9 | 7.22 | 59.33 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne` | TP11 | 82 | 7200 | 30, 60 | 10k, 100k | 0.6474 | 8641.0 | 38.6 | 0.00 | 60.12 |
| `V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup` | TP12 | 82 | 7200 | 60, 120 | 50k, 150k | 0.6789 | 8809.2 | 76.8 | 0.00 | 57.85 |

### Spatial heatmaps

**TP01 — Baseline**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP01_Baseline](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP01_Baseline.png)

**TP02 — LowLoad**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP02_LowLoad](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP02_LowLoad.png)

**TP03 — ManySmall**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP03_ManySmall](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP03_ManySmall.png)

**TP04 — FewLarge**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP04_FewLarge](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP04_FewLarge.png)

**TP05 — CriticalTTL**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP05_CriticalTTL.png)

**TP06 — OneToMany**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP06_OneToMany](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP06_OneToMany.png)

**TP07 — BurstWindow**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP07_BurstWindow.png)

**TP08 — HubTarget**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP08_HubTarget](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP08_HubTarget.png)

**TP09 — Bimodal**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP09_Bimodal](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP09_Bimodal.png)

**TP10 — Storm**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP10_Storm](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP10_Storm.png)

**TP11 — ManyToOne**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP11_ManyToOne.png)

**TP12 — GroupToGroup**

![V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup](assets/vehicles/heatmaps/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid/V5_CarOwnership_100_ManhattanMidtownGridMidtownGrid__TP12_GroupToGroup.png)

### Interpretation

Differs from V4 mainly in car-use parameters; heatmaps and KPI tables show how ownership shifts office/commute timing on fixed topology.

## Validation status

```bash
python3 scenarios/setup/regenerate_family_routes.py --map ManhattanMidtownGrid --apply --install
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

See also: [Traffic Profiles](06-Traffic-Profiles.md) · [Spatial Occupancy](08-Spatial-Occupancy.md) · [Scenario Families](05-Scenario-Families.md)
