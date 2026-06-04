# Spatial occupancy and multi-denominator coverage

Spatial occupancy measures **where nodes have been** on the movement map over a simulation run. It is a proxy for geographic exploration, not for routing performance or message delivery.

## Simulator outputs (Java)

With `spatial_occupancy_reports_overrides.txt`:

| File | Content |
|------|---------|
| `{scenario}_spatial_occupancy_grid.csv` | Final visit counts per cell |
| `{scenario}_spatial_coverage_timeseries.csv` | World coverage per time bin (`coverage_pct`) |
| `{scenario}_spatial_occupancy_summary.csv` | `final_coverage_pct`, time-to-thresholds |
| `{scenario}_NodePositionReport.csv` | Optional `time,node_id,x,y` for replay |

Java uses denominator **`gridSize²` over full `worldSize`** → `final_coverage_pct` / `coverage_world_pct`.

**After a `worldSize` change:** re-run simulations before post-processing. `analyze_spatial_occupancy.py` reads `worldSize` from `.settings` and sets `world_size_mismatch` when the summary CSV still reflects an old run. Do not compare `coverage_world_pct` across pre/post calibration reports.

Calibration: [world_size_occupancy_calibration.md](../analysis/reports/spatial/world_size_occupancy_calibration.md).

## Post-process metrics (Python)

Script: `scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py`  
Library: `scenarios/analysis/lib/spatial_coverage.py`

| Column | Role |
|--------|------|
| `coverage_world_pct` | Legacy / transparency (Java rectangle) |
| `coverage_map_bbox_pct` | Visited / cells inside `roads.wkt` bbox |
| **`coverage_road_cells_pct`** | **Primary paper metric** — visited / road cells |
| `coverage_road_buffer_{10,15,25}m_pct` | Sensitivity (morphological buffer) |

Merged table: `scenarios/analysis/data/spatial_occupancy_metrics.csv`  
Enriched timeseries: `scenarios/analysis/data/spatial_coverage_timeseries.csv` (multi-metric bins when `NodePositionReport` exists).

Validation example: [spatial_occupancy_denominator_validation.md](../analysis/reports/spatial/spatial_occupancy_denominator_validation.md).

## CLI

```bash
python3 scenarios/analysis/scripts/validation/analyze_spatial_occupancy.py \
  --reports-dir reports \
  --manifest scenarios/corpus_v1/manifest.csv \
  --zoom-mode roads
```

| Flag | Default | Purpose |
|------|---------|---------|
| `--zoom-mode` | `roads` | Right heatmap panel: `visited`, `map_bbox`, or `roads` |
| `--primary-metric` | `coverage_road_cells_pct` | Documented default for titles / reports |
| `--heatmap-layout` | `dual` | `dual`, `full`, or `zoom` |
| `--name-regex` | — | Subset scenarios; merge into existing CSVs |
| `--skip-heatmaps` | off | Metrics / timeseries only |

Heatmap left title example: `world 40.2% · map bbox 67.9% · road cells 91.4% · buffer25 76.4%`.

## Interpretation

- **Do not** treat low `coverage_world_pct` on campus/urban maps as a simulation failure.
- Compare families using **`coverage_road_cells_pct`** (and map context), not world % alone.
- Spatial occupancy ≠ connectivity ([connectivity timeline](../analysis/lib/connectivity_timeline.py)).

## See also

- [Maps and map generation](02-Maps-and-Map-Generation) — relationship with `worldSize` and roads
- [Usage](04-Usage) — commands and overlays
- [spatial_occupancy_report.md](../analysis/reports/spatial/spatial_occupancy_report.md) — detailed methodology