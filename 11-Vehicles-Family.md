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

### Spatial heatmaps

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

### Spatial heatmaps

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

### Spatial heatmaps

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

### Spatial heatmaps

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

### Spatial heatmaps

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
