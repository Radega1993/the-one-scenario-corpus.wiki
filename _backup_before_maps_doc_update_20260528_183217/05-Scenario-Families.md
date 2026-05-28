# Scenario families

The benchmark corpus groups scenarios into seven **environmental families**. Each family uses one fixed map and a distinct mobility methodology.

| Family | Map | Wiki detail |
|--------|-----|-------------|
| `01_urban` | HelsinkiDowntown | [06-Urban-Family](06-Urban-Family.md) |
| `02_campus` | KumpulaCampus | [07-Campus-Family](07-Campus-Family.md) |
| `03_vehicles` | ManhattanMidtownGrid | [08-Vehicles-Family](08-Vehicles-Family.md) |
| `04_rural` | NuuksioSparseTrails | [09-Rural-Family](09-Rural-Family.md) |
| `05_disaster` | HelsinkiDisrupted | [10-Disaster-Family](10-Disaster-Family.md) |
| `06_social` | KallioCommunityCompact | [11-Social-Family](11-Social-Family.md) |
| `07_stress_controls` | ControlCompactGrid | [02-Maps-and-Map-Generation](02-Maps-and-Map-Generation.md) |

## Corpus layout

- **Base scenarios:** `scenarios/base_scenarios/{family}/` — mobility and structure only.
- **Main corpus:** `scenarios/corpus_v1/{family}/` — base × 12 traffic profiles (TP01–TP12).
- **Stress:** `scenarios/stress_controls/` — protocol stress (synthetic map).

## Map preparation

See [02-Maps-and-Map-Generation](02-Maps-and-Map-Generation.md) for WKT assets, validation, and figures.

**Paper-ready status:** HelsinkiDowntown, KumpulaCampus, ManhattanMidtownGrid, NuuksioSparseTrails, HelsinkiDisrupted, and KallioCommunityCompact are closed; ControlCompactGrid is stress-lab only.
