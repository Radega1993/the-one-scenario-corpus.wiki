# Maps Used and How to Generate Them

## Purpose of this page

This page documents **which maps the benchmark corpus uses**, **why each scenario family is bound to a specific map**, and **how to regenerate or validate map assets** for The ONE simulator.

It covers the active benchmark trees:

| Tree | Path | Scenarios with maps |
|------|------|--------------------:|
| Structural bases | `scenarios/base_scenarios/` | 45 |
| Main environmental corpus | `scenarios/corpus_v1/` | 540 |
| Protocol stress laboratory | `scenarios/stress_controls/` | 30 |
| **Total (active)** | | **615** |

The corpus is a **synthetic benchmark**, not a collection of real-world mobility traces. Map choice is part of the experimental design: it must be documented and reproducible.

**Related wiki pages:** [Home](Home) · [Installation](03-Installation) · [Usage](04-Usage) · [Scenario Families](05-Scenario-Families) · [Diversity and Correlation](07-Diversity-and-Correlation-Demonstration) · [Spatial occupancy](08-Spatial-Occupancy)

---

## Benchmark map policy

This benchmark is **synthetic**: mobility patterns, host counts, traffic generation, and routing are **parameterised in `.settings` files**, not imported from real-world mobility traces (no CRAWDAD, no GPS replay).

| Design choice | Rationale |
|---------------|-----------|
| **OSM or synthetic maps** | Six environmental families use OpenStreetMap extracts; `07_stress_controls` uses a synthetic grid |
| **One fixed map per environmental family** | Holds road/trail topology constant within a family so KPI differences reflect scenario levers, not map swaps |
| **Within-family variation** | Mobility model parameters, density, traffic profiles (TP01–TP12), buffers, TTL, routing — **not** the map |
| **Between-family variation** | Different environmental archetypes (urban, campus, vehicles, rural, disaster, social) |
| **`ControlCompactGrid`** | Protocol stress/control laboratory only — **not** part of the paper’s environmental corpus |

Canonical WKT lives in `scenarios/maps/wkt/{MapName}/` and is installed to `data/{MapName}/` for The ONE.

---

## Why maps matter in DTN/OppNet simulation

In The ONE, map-based movement models constrain nodes to a **road (or trail) graph**. That graph shapes:

- where nodes can move;
- how often they co-locate (contact opportunities);
- path length, speed limits on edges, and spatial clustering;
- downstream routing KPIs (delivery ratio, latency, overhead).

If scenarios within the same family used **different maps or inconsistent `worldSize` values**, observed performance differences could reflect **topology confounds** rather than traffic profiles, buffers, or routing protocols. The current corpus policy fixes **one map per family** so that within-family variation is attributable to controlled scenario factors.

---

## Current map usage in the corpus

### Settings keys actually used

Active `.settings` files reference maps through:

| Key | Role |
|-----|------|
| `MapBasedMovement.nrofMapFiles` | Always `1` in the active corpus |
| `MapBasedMovement.mapFile1` | Primary road network (`roads.wkt`) — **only map file key used** |
| `MovementModel.worldSize` | Simulation bounds in metres; **one value per map**, shared by all scenarios on that map |
| `GroupN.routeFile` | Auxiliary route waypoints (semantic names per family; see table below) for `BusMovement` / `MapRouteMovement` |
| `GroupN.homeLocationsFile`, `officeLocationsFile`, `meetingSpotsFile` | POI files for `WorkingDayMovement` (urban; vehicle car-ownership subsets) |

**Not used in active scenarios:** `MapBasedMovement.mapFile`, `MapRouteMovement.mapFile`, `ShortestPathMapBasedMovement.mapFile` (shortest-path models inherit `mapFile1`).

**Runtime vs canonical paths:**

- The ONE loads from `data/{MapName}/` at simulation time.
- Version-controlled WKT sources live in `scenarios/maps/wkt/{MapName}/`.
- Install with `bash scenarios/setup/bootstrap_maps.sh --install`.

**Manifest note:** `scenarios/corpus_v1/manifest.csv` does not include a `map_profile` column. Use `scenarios/base_scenarios/manifest.csv` (`map_profile`, `world_size`) as the structural reference, or parse `mapFile1` from `.settings`.

### Map inventory (active benchmark)

Counts are the number of **distinct `.settings` files** with the given `MapBasedMovement.mapFile1` under `base_scenarios/`, `corpus_v1/`, and `stress_controls/` (verified 2026-05).

| Map / dataset name | File path in settings | Scenario families | Scenario count | Movement models affected | `worldSize` (m) | Notes |
|--------------------|----------------------|-------------------|---------------:|--------------------------|-----------------|-------|
| HelsinkiDowntown | `data/HelsinkiDowntown/roads.wkt` | `01_urban` | 84 | WorkingDayMovement, BusMovement | 2093 × 1838 | **Paper-ready** — see [09-Urban-Family](09-Urban-Family.md) |
| KumpulaCampus | `data/KumpulaCampus/roads.wkt` | `02_campus` | 72 | ShortestPathMapBasedMovement | 1524 × 1416 | **Paper-ready** — see [10-Campus-Family](10-Campus-Family.md) |
| ManhattanMidtownGrid | `data/ManhattanMidtownGrid/roads.wkt` | `03_vehicles` | 60 | WorkingDayMovement, BusMovement, MapRouteMovement | 2500 × 2366 | **Paper-ready** — see [11-Vehicles-Family](11-Vehicles-Family.md) |
| NuuksioSparseTrails | `data/NuuksioSparseTrails/roads.wkt` | `04_rural` | 144 | ShortestPathMapBasedMovement, MapRouteMovement | 2848 × 2945 | **Paper-ready** — see [12-Rural-Family](12-Rural-Family.md) |
| HelsinkiDisrupted | `data/HelsinkiDisrupted/roads.wkt` | `05_disaster` | 108 | ShortestPathMapBasedMovement, MapRouteMovement | 2067 × 2206 | **Paper-ready** — see [13-Disaster-Family](13-Disaster-Family.md) |
| KallioCommunityCompact | `data/KallioCommunityCompact/roads.wkt` | `06_social` | 72 | ShortestPathMapBasedMovement, MapRouteMovement | 1458 × 1529 | **Paper-ready** — see [14-Social-Family](14-Social-Family.md) |
| ControlCompactGrid | `data/ControlCompactGrid/roads.wkt` | `07_stress_controls` | 30 | ShortestPathMapBasedMovement | 2000 × 1700 | Synthetic grid; **stress lab only** |

**Count breakdown:** 45 base scenarios + 540 `corpus_v1` TP variants + 30 `stress_controls` = **615**. Each environmental family has 7–12 base scenarios × 12 traffic profiles (TP01–TP12) in `corpus_v1/`.

### Roads vs routeFile (auxiliary routes)

| Asset | Settings key | Role in The ONE |
|-------|--------------|-----------------|
| `roads.wkt` | `MapBasedMovement.mapFile1` | Street/trail graph — all map-based mobility |
| Route WKT (see semantic table) | `GroupN.routeFile` | **Waypoint list** for `BusMovement` / `MapRouteMovement` |
| `A_homes.wkt`, etc. | `homeLocationsFile`, … | POIs for `WorkingDayMovement` |

**Semantic route files (active maps):**

| Map | Route file(s) | Family label |
|-----|---------------|--------------|
| HelsinkiDowntown | `A_bus.wkt`, `B_bus.wkt`, `C_bus.wkt` | urban bus |
| ManhattanMidtownGrid | `A_vehicle_route.wkt`, `B_vehicle_route.wkt` | vehicle grid |
| NuuksioSparseTrails | `A_ranger_patrol.wkt` | ranger patrol |
| HelsinkiDisrupted | `A_emergency_route.wkt`, `B_mule_route.wkt` | disaster |
| KumpulaCampus | `A_campus_shuttle.wkt` | optional figure asset (no `routeFile` in corpus) |
| KallioCommunityCompact | `A_community_route.wkt`, `B_community_route.wkt` | optional assets |
| ControlCompactGrid | `A_control_route.wkt` | synthetic stress (no `routeFile` in corpus) |

**Important:** **Solid** lines in map figures are **resolved paths on `roads.wkt`** (Dijkstra between stops). **Dotted** lines show stop order only. Neither layer is extra road geometry.

### Map previews

The following previews show the final map assigned to each family in simulation-aligned coordinates. Blue lines represent the road/trail graph. Solid coloured routes represent resolved paths over the graph. Dotted routes represent stop order references. Points represent POIs. The stress-control map is synthetic and is not used as an environmental scenario family.

Wiki figures use `assets/maps/*.png` (paper/wiki previews, no red QA markers). Figures named `*_validation.png` under `scenarios/analysis/figures/maps/` are for internal QA only and are **not** used in this gallery. **Red markers** (when present) indicate geometry warnings on validation figures only.

For a first-time environment setup, see [Installation](03-Installation).

| | |
|:---:|:---:|
| **HelsinkiDowntown** (`01_urban`) | **KumpulaCampus** (`02_campus`) |
| ![HelsinkiDowntown road network](assets/maps/HelsinkiDowntown.png) | ![KumpulaCampus road network](assets/maps/KumpulaCampus.png) |
| **ManhattanMidtownGrid** (`03_vehicles`) | **NuuksioSparseTrails** (`04_rural`) |
| ![ManhattanMidtownGrid road network](assets/maps/ManhattanMidtownGrid.png) | ![NuuksioSparseTrails road network](assets/maps/NuuksioSparseTrails.png) |
| **HelsinkiDisrupted** (`05_disaster`) | **KallioCommunityCompact** (`06_social`) |
| ![HelsinkiDisrupted road network](assets/maps/HelsinkiDisrupted.png) | ![KallioCommunityCompact road network](assets/maps/KallioCommunityCompact.png) |
| **ControlCompactGrid** (`07_stress_controls`) | |
| ![ControlCompactGrid synthetic grid](assets/maps/ControlCompactGrid.png) | |

Source WKT: `scenarios/maps/wkt/{MapName}/`. Regenerate figures:

```bash
python3 scenarios/setup/build_map_route_semantic_inventory.py
python3 scenarios/setup/regenerate_family_routes.py --all --apply --install
python3 scenarios/setup/rename_route_files_semantic.py --apply
python3 scenarios/setup/build_map_assets_inventory.py --include-data
python3 scenarios/setup/validate_bus_routes.py
python3 scenarios/setup/validate_map_pois.py
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --validation
scenarios/analysis/.venv/bin/python scenarios/setup/render_wiki_map_previews.py --paper-ready
```

`--paper-ready` writes the same PNG to `assets/maps/`, `analysis/figures/maps/`, and `analysis/figures/paper/maps/*_paper_ready.png`. `--validation` also writes `*_validation.png` (QA only).

Reports: `scenarios/analysis/reports/maps/map_assets_final_validation.md`

### Graph metrics (from validation pipeline)

From `scenarios/analysis/data/map_inventory.csv` (generated by `validate_maps.py`):

| Map | Source | Road segments | Graph nodes | Span (m) | Coverage (%) | Homes | Offices | Meeting spots |
|-----|--------|--------------:|------------:|----------|-------------:|------:|--------:|----------------:|
| HelsinkiDowntown | OSM | 575 | 2531 | 1693 × 1438 | 11.86 | 80 | 40 | 25 |
| KumpulaCampus | OSM | 4059 | 3632 | 1127 × 1016 | 50.69 | 30 | 20 | 15 |
| ManhattanMidtownGrid | OSM | 568 | 2116 | 2099 × 1966 | 12.08 | 60 | 50 | 30 |
| NuuksioSparseTrails | OSM | 326 | 965 | 2450 × 2544 | 5.35 | 10 | 5 | 8 |
| HelsinkiDisrupted | OSM | 8398 | 7338 | 1690 × 1853 | 45.54 | 40 | 25 | 15 |
| KallioCommunityCompact | OSM | 7204 | 5522 | 1103 × 1128 | 59.30 | 70 | 20 | 30 |
| ControlCompactGrid | synthetic | 24 | 143 | 1800 × 1500 | 11.56 | 50 | 30 | 20 |

Coverage is road length divided by `worldSize` area; **low coverage is expected** on large rural or downtown windows and does not by itself imply invalid mobility.

### Auxiliary WKT files

| Auxiliary path | Used by | Scenario files (approx.) |
|----------------|---------|---------------------------|
| `data/HelsinkiDowntown/A_homes.wkt`, `A_offices.wkt`, `A_meetingspots.wkt`, `A_bus.wkt` | `01_urban` WorkingDayMovement + BusMovement | 91 (all urban) |
| `data/ManhattanMidtownGrid/A_homes.wkt`, … (POI set) | `03_vehicles` V4/V5 car-ownership | 26 (2 bases × 12 TPs + 2 bases) |
| `data/ManhattanMidtownGrid/A_vehicle_route.wkt`, `B_vehicle_route.wkt` | Vehicle bus/taxi groups | 65 (all vehicle) |
| `data/NuuksioSparseTrails/A_ranger_patrol.wkt` | Rural patrol / mule routes | 13 |
| `data/HelsinkiDisrupted/A_emergency_route.wkt` | Disaster bus routes | 13 |

**Legacy / retired:** maps `HelsinkiMedium` and `Manhattan` appear only under `scenarios/_archive/` and are **not** part of the active benchmark.

---

## Map assignment by family

| Family | Assigned map | Map type | Main movement models | Why this map fits the family | Paper status |
|--------|--------------|----------|----------------------|------------------------------|--------------|
| `01_urban` | HelsinkiDowntown | OSM urban downtown | WorkingDayMovement, BusMovement | Dense city-centre street network with homes, offices, meeting spots and bus routes; suitable for commuter-like mobility | **Paper-ready** |
| `02_campus` | KumpulaCampus | OSM campus-scale network | ShortestPathMapBasedMovement | Compact university-like environment with pedestrian-scale mobility and internal paths | **Paper-ready** |
| `03_vehicles` | ManhattanMidtownGrid | OSM urban grid / vehicle-oriented network | MapRouteMovement, BusMovement, WorkingDayMovement | Grid-like road topology suitable for taxis, buses and vehicle-based mobility | **Paper-ready** |
| `04_rural` | NuuksioSparseTrails | OSM sparse trail network | ShortestPathMapBasedMovement, ClusterMovement, MapRouteMovement | Sparse forest/trail topology designed to produce low contact opportunities and rural DTN conditions | **Paper-ready** |
| `05_disaster` | HelsinkiDisrupted | OSM industrial/disrupted urban area | ShortestPathMapBasedMovement, ClusterMovement, MapRouteMovement | Constrained road topology suitable for emergency response, rescue, mule routes and disrupted mobility | **Paper-ready** |
| `06_social` | KallioCommunityCompact | OSM compact residential neighbourhood | ShortestPathMapBasedMovement, ClusterMovement | Compact dense neighbourhood suitable for community clusters, repeated local contacts and social mixing | **Paper-ready** |
| `07_stress_controls` | ControlCompactGrid | Synthetic grid | ShortestPathMapBasedMovement | Controlled artificial topology used to isolate protocol stress behaviour; not part of the environmental corpus | **Stress/control only** |

Family detail pages: [09-Urban-Family](09-Urban-Family.md) · [10-Campus-Family](10-Campus-Family.md) · [11-Vehicles-Family](11-Vehicles-Family.md) · [12-Rural-Family](12-Rural-Family.md) · [13-Disaster-Family](13-Disaster-Family.md) · [14-Social-Family](14-Social-Family.md) · [15-Stress-Controls-Family](15-Stress-Controls-Family.md)

### Summary (family → map → type)

| Family | Assigned map | Type | Reason |
|--------|--------------|------|--------|
| `01_urban` | HelsinkiDowntown | OSM urban downtown | Dense city-centre environment for commuter-like mobility |
| `02_campus` | KumpulaCampus | OSM campus-scale | Compact university-like environment |
| `03_vehicles` | ManhattanMidtownGrid | OSM grid / vehicle-oriented | Vehicle and route-based mobility |
| `04_rural` | NuuksioSparseTrails | OSM sparse trails | Sparse low-contact rural mobility |
| `05_disaster` | HelsinkiDisrupted | OSM disrupted urban area | Emergency / disrupted mobility |
| `06_social` | KallioCommunityCompact | OSM compact neighbourhood | Community clusters and repeated local contacts |
| `07_stress_controls` | ControlCompactGrid | Synthetic grid | Protocol stress / control only |

### Stress vs traffic-stress (important distinction)

- **`stress_controls/` (30 scenarios):** separate benchmark slice using `ControlCompactGrid`. Family `07_stress_controls` is **not** part of the 540-scenario environmental core in `corpus_v1/`.
- **Traffic-profile stress inside `corpus_v1/`:** TP04, TP05, TP09, TP10, TP11 (and related load patterns) still run on the **family-assigned real maps**. They stress message generation and buffers, not map topology.

---

## Methodological assignment criteria

**Current implementation (2026-05 migration):** one fixed map (and one `worldSize`) per family. This replaced the **legacy / retired** practice of mixing `HelsinkiMedium` / `Manhattan` and tuning `worldSize` per scenario (see superseded note in `scenarios/analysis/docs/MAPAS_Y_VARIEDAD.md`).

Assignment criteria by archetype:

| Archetype | Map requirement | Current map |
|-----------|-----------------|-------------|
| Urban | Dense street topology, POIs, transit routes | HelsinkiDowntown |
| Campus | Compact pedestrian-scale environment | KumpulaCampus |
| Vehicles | Drive network, grid-like roads, route-based carriers | ManhattanMidtownGrid |
| Rural | Sparse edges, large world, long inter-contact gaps | NuuksioSparseTrails |
| Disaster | Constrained/industrial fabric, plausible disruption narratives | HelsinkiDisrupted |
| Social | Compact residential fabric; clustering overlays on map | KallioCommunityCompact |
| Stress controls | Controlled topology, no geographic bias | ControlCompactGrid (synthetic) |

**Social scenarios:** community structure is primarily encoded in `ClusterMovement` and group parameters; the map provides a plausible spatial canvas but does not define communities by itself.

**Stress scenarios:** intentionally **not** representative environments; they are controlled extremes for protocol behaviour.

---

## Map preparation workflow

### Automated pipeline (recommended)

Prerequisites and full pipeline are documented in `scenarios/maps/README.md` and `scenarios/analysis/reports/map_preparation_pipeline.md`.

```bash
# From repository root
pip install -r scenarios/setup/requirements_maps.txt

# Download OSM → convert to WKT → validate (writes scenarios/maps/wkt/)
bash scenarios/setup/bootstrap_maps.sh

# Copy WKT into data/ for The ONE
bash scenarios/setup/bootstrap_maps.sh --install

# Force re-download of OSM caches
bash scenarios/setup/bootstrap_maps.sh --force-download
```

`bootstrap_maps.sh` runs sequentially:

1. **`scenarios/setup/download_maps.sh`** — Fetches street graphs via Overpass / `osmnx` using bounding boxes in `scenarios/setup/map_config.py` (`MAP_DEFS`). Writes GraphML/GeoJSON under `scenarios/maps/raw/` (regenerable, not required in git).
2. **`scenarios/setup/prepare_maps.py`** — Reprojects to metres (EPSG:3067 for Helsinki areas, EPSG:32618 for Manhattan), keeps the **largest weakly connected component**, exports `roads.wkt`, POI `POINT` files, bus `LINESTRING` routes, and `metadata.json`. Sets `worldSize = road span + WORLD_SIZE_MARGIN_M` (200 m margin in `map_config.py`).
3. **`scenarios/setup/validate_maps.py`** — Checks connectivity, POI bounds, bus routes, worldSize consistency; updates `scenarios/analysis/data/map_inventory.csv` and `scenarios/maps/validation/*.json`.

Canonical definitions (bbox, CRS, family binding): `scenarios/setup/map_config.py`.

### WKT format and The ONE loading

The ONE expects plain-text WKT:

- Roads: `LINESTRING (x1 y1, x2 y2, ...)`
- POIs: `POINT (x y)`
- Coordinates in **metres** (projected CRS, not WGS84 lat/lon)

On load, The ONE mirrors the Y axis and translates the minimum corner to the origin. The analysis pipeline applies the same transform in `scenarios/analysis/lib/map_context.py` (`wkt_to_sim_coords`) so heatmaps align with simulation coordinates.

The road graph **must be connected**; otherwise simulation fails with `SimMap is not fully connected`.

### Recommended preparation workflow (manual extensions)

Use only when changing map coverage:

1. Edit bbox or `network_type` in `scenarios/setup/map_config.py` for the target map.
2. Run `bootstrap_maps.sh` (optionally `--force-download`).
3. Inspect `scenarios/maps/validation/{MapName}.json` and `map_inventory.csv`.
4. Run `bash scenarios/setup/bootstrap_maps.sh --install`.
5. If `.settings` must be updated to new `worldSize` or paths: `python3 scenarios/setup/migrate_corpus_maps.py --dry-run` then apply without `--dry-run`; same for bases via `migrate_base_scenarios_maps.py`.
6. Rebuild `scenarios/base_scenarios/manifest.csv`: `python3 scenarios/setup/build_base_scenarios_manifest.py`.
7. Smoke-run one scenario per affected family (see validation section).

---

## How to validate map consistency

Technical checklist before trusting new or modified maps:

| Check | How |
|-------|-----|
| Files present | `ls data/{MapName}/roads.wkt` for each map in the table above |
| Pipeline validation | `python3 scenarios/setup/validate_maps.py` → status `PASS` in `map_inventory.csv` |
| Settings alignment | `grep mapFile1 scenarios/corpus_v1/*/*.settings` — paths must match installed `data/` trees |
| Simulation starts | Run The ONE on one `.settings` per family; no `SimMap is not fully connected` |
| Nodes on network | Visual GUI or movement logs; nodes should not sit permanently outside roads |
| Mobility occurs | Non-static positions over time; contacts not universally zero (except designed sparse rural cases) |
| Spatial plausibility | `python3 scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py --manifest scenarios/corpus_v1/manifest.csv --reports-dir reports --corpus corpus_v1` — heatmaps should match family narrative (dense urban vs sparse rural) |
| Audit cross-check | `python3 scenarios/analysis/scripts/validation/audit_settings.py --manifest scenarios/corpus_v1/manifest.csv` → `data/settings_audit.csv` |

**Minimal smoke set (one file each):**

- `scenarios/base_scenarios/01_urban/U1_CBD_Commuting_HelsinkiDowntown.settings`
- `scenarios/base_scenarios/02_campus/C1_Campus_ClassChange.settings`
- `scenarios/base_scenarios/03_vehicles/V1_TaxiLow_ManhattanMidtownGrid.settings`
- `scenarios/base_scenarios/04_rural/R1_Rural_SparseSPMM.settings`
- `scenarios/base_scenarios/05_disaster/D1_ShelterHotspots_EmergencyMobility.settings`
- `scenarios/base_scenarios/06_social/S1_StrongCommunities_LimitedMixing.settings`
- `scenarios/stress_controls/T1_ManySmallMsgs_HighRate__TP01_Baseline.settings`

---

## Relationship with spatial occupancy and useful simulation time

Maps define the **spatial domain** for movement and for post-processing of `SpatialOccupancyReport`:

- Heatmaps overlay `roads.wkt` (via `map_context.build_map_context`) with occupancy grids.
- Post-process metrics (`spatial_occupancy_metrics.csv`) include **`coverage_road_cells_pct`** (primary) and `coverage_world_pct` (full `worldSize` rectangle). Low world % on maps with large margins is **expected**, not a sign of invalid mobility.
- A large `worldSize` with low road infrastructure density (e.g. Nuuksio) can yield low road-cell coverage without being a failed scenario — it reflects sparse infrastructure by design.

When comparing families, use **road-cell coverage** together with map span and traffic profile, not `coverage_world_pct` alone.

See: [08-Spatial-Occupancy](08-Spatial-Occupancy) and useful simulation time documentation under `scenarios/analysis/reports/validation/`.

---

## Maps and experimental results

Maps influence:

| Effect | Mechanism |
|--------|-----------|
| Contact rate / opportunistic connectivity | Co-location on shared edges and crossings |
| Spatial accessibility | Reachable destinations, path lengths |
| Delivery opportunities | Coupling between mobility and traffic sinks/sources |
| Latency and overhead | Fewer contacts → longer paths through time |
| Congestion (buffer pressure) | Crowded areas increase encounter competition |
| Protocol comparability | Fixed map within family holds topology constant across protocols |

**Limitations (do not over-interpret):**

- **Map visited ≠ end-to-end connectivity** — routing and buffers still dominate delivery.
- **Spatial occupancy ≠ delivery ratio** — traffic profile and TTL matter independently.
- **Realistic map ≠ realistic mobility** — movement models and parameters are synthetic.
- **Single map per family ≠ global representativeness** — results generalise to the archetype, not to all cities.

---

## Reproducibility checklist

### Expected files and directories

| Path | Purpose |
|------|---------|
| `scenarios/maps/wkt/{MapName}/roads.wkt` | Version-controlled canonical WKT |
| `scenarios/maps/wkt/{MapName}/A_*.wkt` | POI and bus routes where applicable |
| `data/{MapName}/` | Runtime copy for The ONE (`--install`) |
| `scenarios/analysis/data/map_inventory.csv` | Validated metrics snapshot |
| `scenarios/maps/validation/{MapName}.json` | Per-map validation report |
| `scenarios/base_scenarios/manifest.csv` | `map_profile` per structural base |
| `scenarios/.wiki-clone/assets/maps/*.png` | Wiki road-network previews |

### Commands

```bash
# Install / regenerate maps
pip install -r scenarios/setup/requirements_maps.txt
bash scenarios/setup/bootstrap_maps.sh --install

# Validate map files
python3 scenarios/setup/validate_maps.py

# Audit .settings (run per manifest)
python3 scenarios/analysis/scripts/validation/audit_settings.py \
  --manifest scenarios/corpus_v1/manifest.csv
python3 scenarios/analysis/scripts/validation/audit_settings.py \
  --manifest scenarios/base_scenarios/manifest.csv
python3 scenarios/analysis/scripts/validation/audit_settings.py \
  --manifest scenarios/stress_controls/manifest.csv

# Detect broken map paths
grep -rh 'mapFile1' scenarios/base_scenarios scenarios/corpus_v1 scenarios/stress_controls \
  | sed 's/.*= //' | sort -u
ls -d data/*/roads.wkt 2>/dev/null | sort

# Dry-run map migration (if policy changes)
python3 scenarios/setup/migrate_corpus_maps.py --dry-run

# Spatial occupancy / heatmaps (after simulations)
python3 scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --manifest scenarios/corpus_v1/manifest.csv \
  --reports-dir reports \
  --corpus corpus_v1
```

### Benchmark scope reminder

| Corpus | Scenarios | CLI / analysis default |
|--------|----------:|------------------------|
| `corpus_v1/` | 540 | `--corpus corpus_v1` (environmental benchmark) |
| `stress_controls/` | 30 | Separate; `--include-stress` for 570 total |
| Combined | 570 | Not the same as legacy `corpus_v2` (retired name) |

---

## Known limitations

- **Geographic concentration:** five Helsinki OSM extracts plus one Manhattan bbox; not globally representative.
- **OSM variability:** re-downloads can differ slightly unless `scenarios/maps/raw/` is cached and committed or archived.
- **Coverage vs worldSize:** several maps use a wide bounding box relative to road length; occupancy heatmaps can look “empty” at a glance.
- **Synthetic stress grid:** `ControlCompactGrid` is for protocol isolation, not ecological validation.
- **Superseded documentation:** `scenarios/analysis/docs/MAPAS_Y_VARIEDAD.md` describes the old **HelsinkiMedium + per-scenario worldSize** diversity strategy; the active corpus uses **family-fixed OSM maps** instead.
- **Analysis labels:** `map_context.py` may still infer legacy dataset names (`HelsinkiMedium`, `Manhattan`) for spatial plots even when settings reference `HelsinkiDowntown` / `ManhattanMidtownGrid`.

---

## Open items / To verify

| Item | Status |
|------|--------|
| Wiki pages [Installation](Installation), [Usage](Usage), [Scenario Families](Scenario-Families), etc. | Forward references only |
| POI files with FAIL in `map_poi_validation.csv` | Documented exceptions (OSM offices/meetingspots); 100% inside `worldSize` |
| `audit_settings.py` report template | May still mention HelsinkiMedium; regenerate if needed |
| `map_context.py` labels | May alias new map names to legacy labels in spatial plots |
| Re-simulation after bus repair | Recommended for urban, vehicles, R4, D5 (see `bus_route_repair_plan.md`) |

---

*Map policy references: `scenarios/setup/map_config.py`, `scenarios/analysis/reports/map_preparation_pipeline.md`, `scenarios/analysis/reports/map_policy_migration_report.md`.*
